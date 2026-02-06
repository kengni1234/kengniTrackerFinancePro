-- KengniTracker Finance Pro - Database Schema
-- Compatible with PostgreSQL and SQLite

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'user',
    status VARCHAR(50) DEFAULT 'active',
    preferred_currency VARCHAR(10) DEFAULT 'EUR',
    timezone VARCHAR(100) DEFAULT 'Europe/Paris',
    theme VARCHAR(50) DEFAULT 'light',
    notifications_email INTEGER DEFAULT 1,
    notifications_app INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

-- Financial transactions
CREATE TABLE IF NOT EXISTS financial_transactions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    type VARCHAR(50) NOT NULL CHECK(type IN ('revenue', 'expense', 'receivable', 'credit', 'debt', 'investment')),
    category VARCHAR(100) NOT NULL,
    subcategory VARCHAR(100),
    reason TEXT NOT NULL,
    usage TEXT,
    amount DECIMAL(15,2) NOT NULL,
    currency VARCHAR(10) DEFAULT 'EUR',
    date DATE NOT NULL,
    time TIME NOT NULL,
    payment_method VARCHAR(100),
    reference VARCHAR(255),
    status VARCHAR(50) DEFAULT 'completed' CHECK(status IN ('completed', 'pending', 'cancelled')),
    notes TEXT,
    tags TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trading positions
CREATE TABLE IF NOT EXISTS positions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    symbol VARCHAR(20) NOT NULL,
    asset_type VARCHAR(50) DEFAULT 'stock',
    quantity DECIMAL(15,6) NOT NULL,
    avg_price DECIMAL(15,2) NOT NULL,
    current_price DECIMAL(15,2) NOT NULL,
    status VARCHAR(50) DEFAULT 'open',
    platform VARCHAR(100),
    notes TEXT,
    stop_loss DECIMAL(15,2),
    take_profit DECIMAL(15,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    closed_at TIMESTAMP
);

-- Trading transactions
CREATE TABLE IF NOT EXISTS transactions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    symbol VARCHAR(20) NOT NULL,
    type VARCHAR(50) NOT NULL,
    quantity DECIMAL(15,6) NOT NULL,
    price DECIMAL(15,2) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    fees DECIMAL(15,2) DEFAULT 0,
    status VARCHAR(50) DEFAULT 'completed',
    strategy TEXT,
    created_at TIMESTAMP NOT NULL
);

-- Trading journal
CREATE TABLE IF NOT EXISTS trading_journal (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    transaction_id INTEGER REFERENCES transactions(id),
    symbol VARCHAR(20) NOT NULL,
    date DATE NOT NULL,
    time TIME NOT NULL,
    type VARCHAR(50) NOT NULL CHECK(type IN ('buy', 'sell')),
    quantity DECIMAL(15,6) NOT NULL,
    entry_price DECIMAL(15,2) NOT NULL,
    exit_price DECIMAL(15,2),
    profit_loss DECIMAL(15,2),
    strategy TEXT,
    setup_description TEXT,
    emotions TEXT,
    mistakes TEXT,
    lessons_learned TEXT,
    notes TEXT,
    image_path TEXT,
    chart_analysis TEXT,
    market_conditions TEXT,
    risk_reward_ratio DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- AI Analysis
CREATE TABLE IF NOT EXISTS ai_analysis (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    analysis_type VARCHAR(50) NOT NULL CHECK(analysis_type IN ('financial', 'trading', 'psychological', 'strategy')),
    subject TEXT,
    insights TEXT NOT NULL,
    recommendations TEXT,
    warnings TEXT,
    confidence_score DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trader scores
CREATE TABLE IF NOT EXISTS trader_scores (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    date DATE NOT NULL,
    overall_score DECIMAL(5,2) NOT NULL,
    discipline_score DECIMAL(5,2),
    risk_management_score DECIMAL(5,2),
    strategy_consistency_score DECIMAL(5,2),
    emotional_control_score DECIMAL(5,2),
    profitability_score DECIMAL(5,2),
    monthly_trades INTEGER,
    win_rate DECIMAL(5,2),
    profit_factor DECIMAL(10,2),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Psychological patterns
CREATE TABLE IF NOT EXISTS psychological_patterns (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    pattern_type VARCHAR(50) NOT NULL CHECK(pattern_type IN ('FOMO', 'revenge_trading', 'overtrading', 'overconfidence', 'fear', 'greed')),
    severity VARCHAR(20) CHECK(severity IN ('low', 'medium', 'high', 'critical')),
    detected_date DATE NOT NULL,
    description TEXT,
    evidence TEXT,
    recommendations TEXT,
    status VARCHAR(50) DEFAULT 'active' CHECK(status IN ('active', 'resolved', 'monitoring')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Reports
CREATE TABLE IF NOT EXISTS reports (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    report_type VARCHAR(50) NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    revenue DECIMAL(15,2) DEFAULT 0,
    expenses DECIMAL(15,2) DEFAULT 0,
    profit DECIMAL(15,2) DEFAULT 0,
    profit_margin DECIMAL(5,2) DEFAULT 0,
    data TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Notifications
CREATE TABLE IF NOT EXISTS notifications (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    type VARCHAR(50) NOT NULL CHECK(type IN ('alert', 'warning', 'info', 'success')),
    title VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    is_read INTEGER DEFAULT 0,
    action_url TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_financial_transactions_user_date ON financial_transactions(user_id, date DESC);
CREATE INDEX IF NOT EXISTS idx_positions_user_status ON positions(user_id, status);
CREATE INDEX IF NOT EXISTS idx_transactions_user_date ON transactions(user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_trading_journal_user_date ON trading_journal(user_id, date DESC);
CREATE INDEX IF NOT EXISTS idx_notifications_user_unread ON notifications(user_id, is_read);
