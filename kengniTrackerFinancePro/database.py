"""
Database management module for KengniTracker Finance Pro
Supports both PostgreSQL (production) and SQLite (development)
"""

import os
import sqlite3
from urllib.parse import urlparse

# PostgreSQL support
try:
    import psycopg2
    from psycopg2.extras import RealDictCursor
    POSTGRES_AVAILABLE = True
except ImportError:
    POSTGRES_AVAILABLE = False

# Configuration
DB_FILE = 'kengni_finance.db'
DATABASE_URL = os.environ.get('DATABASE_URL')
USE_POSTGRES = DATABASE_URL and DATABASE_URL.startswith('postgres') and POSTGRES_AVAILABLE


def get_db_connection():
    """Create and return database connection (PostgreSQL or SQLite)"""
    try:
        # Production: PostgreSQL
        if USE_POSTGRES:
            # Render uses "postgres://" but psycopg2 wants "postgresql://"
            db_url = DATABASE_URL
            if db_url.startswith("postgres://"):
                db_url = db_url.replace("postgres://", "postgresql://", 1)
            
            connection = psycopg2.connect(db_url, cursor_factory=RealDictCursor)
            connection.autocommit = False
            return connection
        
        # Development: SQLite
        else:
            connection = sqlite3.connect(DB_FILE, timeout=30.0, check_same_thread=False)
            connection.row_factory = sqlite3.Row
            return connection
            
    except Exception as e:
        print(f"Database connection error: {e}")
        return None


def execute_sql(conn, sql, params=None):
    """Execute SQL compatible with both PostgreSQL and SQLite"""
    cursor = conn.cursor()
    
    if USE_POSTGRES:
        # Adapter le SQL pour PostgreSQL
        sql = sql.replace('INTEGER PRIMARY KEY AUTOINCREMENT', 'SERIAL PRIMARY KEY')
        sql = sql.replace('REAL', 'DECIMAL(15,2)')
        sql = sql.replace('TEXT DEFAULT CURRENT_TIMESTAMP', 'TIMESTAMP DEFAULT CURRENT_TIMESTAMP')
        sql = sql.replace("DEFAULT 'completed'", "DEFAULT 'completed'::VARCHAR")
    
    if params:
        cursor.execute(sql, params)
    else:
        cursor.execute(sql)
    
    return cursor


def init_db():
    """Initialize database with all tables"""
    conn = get_db_connection()
    if not conn:
        print("Failed to connect to database")
        return False
    
    try:
        cursor = conn.cursor()
        
        # Lire le schema SQL
        schema_file = 'schema.sql'
        if os.path.exists(schema_file):
            with open(schema_file, 'r') as f:
                schema_sql = f.read()
            
            # Pour PostgreSQL, exécuter directement
            if USE_POSTGRES:
                cursor.execute(schema_sql)
            else:
                # Pour SQLite, adapter le schema
                schema_sql = schema_sql.replace('SERIAL PRIMARY KEY', 'INTEGER PRIMARY KEY AUTOINCREMENT')
                schema_sql = schema_sql.replace('DECIMAL(15,2)', 'REAL')
                schema_sql = schema_sql.replace('DECIMAL(15,6)', 'REAL')
                schema_sql = schema_sql.replace('DECIMAL(10,2)', 'REAL')
                schema_sql = schema_sql.replace('DECIMAL(5,2)', 'REAL')
                schema_sql = schema_sql.replace('VARCHAR(255)', 'TEXT')
                schema_sql = schema_sql.replace('VARCHAR(100)', 'TEXT')
                schema_sql = schema_sql.replace('VARCHAR(50)', 'TEXT')
                schema_sql = schema_sql.replace('VARCHAR(20)', 'TEXT')
                schema_sql = schema_sql.replace('VARCHAR(10)', 'TEXT')
                schema_sql = schema_sql.replace('TIMESTAMP', 'TEXT')
                schema_sql = schema_sql.replace('DATE', 'TEXT')
                schema_sql = schema_sql.replace('TIME', 'TEXT')
                
                # Séparer et exécuter les commandes une par une
                for statement in schema_sql.split(';'):
                    statement = statement.strip()
                    if statement and not statement.startswith('--'):
                        try:
                            cursor.execute(statement)
                        except sqlite3.OperationalError as e:
                            if 'already exists' not in str(e).lower():
                                print(f"SQL Error: {e}")
            
            conn.commit()
            print("✅ Database initialized successfully!")
            
            # Créer un utilisateur par défaut si aucun n'existe
            cursor.execute("SELECT COUNT(*) as count FROM users")
            result = cursor.fetchone()
            user_count = result['count'] if USE_POSTGRES else result[0]
            
            if user_count == 0:
                from werkzeug.security import generate_password_hash
                from datetime import datetime
                
                hashed_password = generate_password_hash('kengni')
                
                if USE_POSTGRES:
                    cursor.execute("""
                        INSERT INTO users (username, email, password, created_at)
                        VALUES (%s, %s, %s, %s)
                    """, ('Fabrice Kengni', 'fabrice.kengni@icloud.com', hashed_password, datetime.now()))
                else:
                    cursor.execute("""
                        INSERT INTO users (username, email, password, created_at)
                        VALUES (?, ?, ?, ?)
                    """, ('Fabrice Kengni', 'fabrice.kengni@icloud.com', hashed_password, datetime.now().isoformat()))
                
                conn.commit()
                print("✅ Default user created (email: fabrice.kengni@icloud.com, password: kengni)")
            
            conn.close()
            return True
            
        else:
            print(f"Schema file not found: {schema_file}")
            conn.close()
            return False
            
    except Exception as e:
        print(f"Database initialization error: {e}")
        if conn:
            conn.rollback()
            conn.close()
        return False


def get_param_placeholder():
    """Return the correct parameter placeholder for the database type"""
    return '%s' if USE_POSTGRES else '?'
