#!/bin/bash

echo "=============================================="
echo "🧪 Test Local - KengniTracker Finance Pro"
echo "=============================================="
echo ""

# Vérifier Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 n'est pas installé"
    exit 1
fi

echo "✅ Python: $(python3 --version)"

# Vérifier pip
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 n'est pas installé"
    exit 1
fi

echo "✅ pip installé"
echo ""

# Créer venv si n'existe pas
if [ ! -d "venv" ]; then
    echo "📦 Création de l'environnement virtuel..."
    python3 -m venv venv
    echo "✅ venv créé"
fi

# Activer venv
echo "🔄 Activation de l'environnement virtuel..."
source venv/bin/activate 2>/dev/null || . venv/Scripts/activate 2>/dev/null

# Installer dépendances
echo "📦 Installation des dépendances..."
pip install -r requirements.txt --quiet

if [ $? -ne 0 ]; then
    echo "❌ Échec de l'installation des dépendances"
    exit 1
fi

echo "✅ Dépendances installées"
echo ""

# Vérifier fichiers nécessaires
echo "🔍 Vérification des fichiers..."

files=("app.py" "database.py" "schema.sql" "requirements.txt")
for file in "${files[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ Fichier manquant: $file"
        exit 1
    fi
    echo "✅ $file"
done

echo ""
echo "=============================================="
echo "🚀 Démarrage de l'application..."
echo "=============================================="
echo ""
echo "📊 Mode: DÉVELOPPEMENT (SQLite)"
echo "🌐 URL: http://localhost:5001"
echo "👤 Email: fabrice.kengni@icloud.com"
echo "🔐 Password: kengni"
echo ""
echo "Appuyez sur Ctrl+C pour arrêter"
echo "=============================================="
echo ""

# Lancer l'app
python3 app.py
