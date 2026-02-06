# 💰 KengniTracker Finance Pro

**Version 2.0** - Application complète de gestion financière et de trading avec analyse IA

## 🌟 Fonctionnalités

### 📊 Gestion Financière
- Suivi des revenus et dépenses
- Catégories personnalisables
- Rapports mensuels/annuels
- Exports (Excel, CSV, PDF)
- Analyse IA des finances

### 📈 Trading & Portfolio
- Gestion de portfolio multi-actifs
- Journal de trading avec images
- Suivi des positions (temps réel via yfinance)
- Analyse psychologique du trading
- Détection de patterns (FOMO, revenge trading, etc.)
- Score de trader

### 🤖 Intelligence Artificielle
- Analyse financière automatique
- Recommandations personnalisées
- Détection de patterns psychologiques
- Assistant conversationnel

### 📱 Autres Fonctionnalités
- Dashboard interactif
- Notifications en temps réel
- Thème clair/sombre
- Multi-devises
- Exports PDF professionnels

## 🚀 Déploiement sur Render

### Méthode Automatique (Recommandée)

1. **Push sur GitHub** :
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/VOTRE_USERNAME/kengniTrackerFinancePro.git
git push -u origin main
```

2. **Connecter à Render** :
   - Allez sur https://render.com
   - Cliquez sur "New +" → "Blueprint"
   - Connectez votre repo GitHub
   - Render détectera automatiquement le `render.yaml`
   - Cliquez sur "Apply"

3. **C'est tout !** 🎉
   - Render créera automatiquement :
     - Le web service
     - La base PostgreSQL
     - Les variables d'environnement

### Méthode Manuelle

1. **Créer la base PostgreSQL** :
   - "New +" → "PostgreSQL"
   - Name : `kengnitrackerfinancepro-db`
   - Plan : Free
   - Créer et copier l'URL

2. **Créer le Web Service** :
   - "New +" → "Web Service"
   - Connectez votre repo
   - Configuration :
     - Name : `kengnitrackerfinancepro`
     - Environment : Python 3
     - Build Command : `pip install -r requirements.txt`
     - Start Command : `gunicorn app:app`
     - Plan : Free

3. **Variables d'environnement** :
```
SECRET_KEY=<générez avec: python -c "import secrets; print(secrets.token_hex(32))">
FLASK_ENV=production
DATABASE_URL=<collez l'URL PostgreSQL>
PYTHON_VERSION=3.11.0
```

## 💻 Installation Locale

### Prérequis
- Python 3.11+
- pip

### Installation

```bash
# Cloner le repo
git clone https://github.com/VOTRE_USERNAME/kengniTrackerFinancePro.git
cd kengniTrackerFinancePro

# Créer un environnement virtuel
python -m venv venv

# Activer l'environnement
# Sur Linux/Mac:
source venv/bin/activate
# Sur Windows:
venv\Scripts\activate

# Installer les dépendances
pip install -r requirements.txt

# Copier le fichier d'environnement
cp .env.example .env

# Générer une SECRET_KEY
python -c "import secrets; print(secrets.token_hex(32))"
# Collez-la dans .env

# Lancer l'application
python app.py
```

L'application sera accessible sur http://localhost:5001

### Compte par défaut
- **Email** : fabrice.kengni@icloud.com
- **Mot de passe** : kengni

## 📁 Structure du Projet

```
kengniTrackerFinancePro/
├── app.py                 # Application Flask principale
├── database.py            # Gestion PostgreSQL/SQLite
├── schema.sql             # Schema de base de données
├── requirements.txt       # Dépendances Python
├── Procfile              # Configuration Render/Heroku
├── render.yaml           # Configuration Blueprint Render
├── .env.example          # Exemple de variables d'env
├── .gitignore            # Fichiers à ignorer
├── README.md             # Ce fichier
├── static/               # Fichiers statiques (CSS, JS, images)
└── templates/            # Templates HTML
```

## 🗄️ Base de Données

L'application supporte :
- **PostgreSQL** (Production - Render)
- **SQLite** (Développement local)

Le switch est automatique basé sur la variable `DATABASE_URL`.

## 📊 Technologies Utilisées

- **Backend** : Flask 3.0
- **Base de données** : PostgreSQL / SQLite
- **Serveur** : Gunicorn
- **Data Analysis** : Pandas, NumPy
- **Trading Data** : yfinance
- **PDF Generation** : ReportLab
- **Excel** : openpyxl
- **Images** : Pillow

## 🔒 Sécurité

- Mots de passe hashés (Werkzeug)
- Secret key depuis variable d'environnement
- HTTPS automatique sur Render
- Protection CSRF
- Sessions sécurisées

## 📈 Performances

- Workers Gunicorn : 2
- Timeout : 120s
- Connexion DB avec pool
- Indexes sur tables principales

## 🐛 Résolution de Problèmes

### L'application ne démarre pas
- Vérifiez les logs Render
- Assurez-vous que `DATABASE_URL` est définie
- Vérifiez que toutes les dépendances sont dans `requirements.txt`

### Erreur de base de données
- Vérifiez que PostgreSQL est créé
- Vérifiez l'URL de connexion
- Les tables sont créées automatiquement au démarrage

### Cold start lent (plan gratuit)
- Normal sur Render Free (30s après inactivité)
- Solution : UptimeRobot pour garder l'app active
- Ou passer au plan payant ($7/mois)

## 📝 License

MIT License - Libre d'utilisation

## 👨‍💻 Auteur

**Fabrice Kengni**
- Email : fabrice.kengni@icloud.com
- GitHub : [@kengni123](https://github.com/kengni123)

## 🙏 Remerciements

Merci d'utiliser KengniTracker Finance Pro !

Pour toute question ou suggestion, n'hésitez pas à ouvrir une issue sur GitHub.

---

⭐ Si vous aimez ce projet, n'oubliez pas de lui donner une étoile sur GitHub !
