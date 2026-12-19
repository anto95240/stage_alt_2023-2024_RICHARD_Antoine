# EduCool

## Description
EduCool est une plateforme pédagogique développée avec Django (Backend) et Vue.js (Frontend). Elle permet aux utilisateurs de s'inscrire, se connecter, et accéder à des fonctionnalités administratives et pédagogiques.

## Prérequis
Avant de commencer, assurez-vous d'avoir installé les éléments suivants :
- [Python 3.11](https://www.python.org/downloads/)
- [Node.js](https://nodejs.org/fr/)
- WampServer/MAMP uniquement si vous choisissez MySQL au lieu de SQLite.

## Installation

### Démarrage rapide (Windows)

1. Installez Python 3.11+ et Node.js si ce n'est pas déjà fait.
2. Double-cliquez sur [`start.bat`](./start.bat) à la racine du dépôt.
3. Le script prépare l'environnement, installe les dépendances manquantes, initialise la base locale et ouvre deux fenêtres de terminal pour le backend et le frontend.
4. Ouvrez `http://localhost:5173` dans votre navigateur. Vous pouvez créer un compte depuis la page d'accueil.

Par défaut, le projet utilise SQLite en développement. La base est créée automatiquement dans `back_side/db.sqlite3` et ne nécessite ni WampServer ni PhpMyAdmin. La base MySQL `education_platform` déjà présente dans PhpMyAdmin n'est pas modifiée.
Sur macOS ou Linux, suivez les étapes manuelles ci-dessous dans deux terminaux au lieu d'utiliser `start.bat`.

Pour arrêter les serveurs, fermez leurs fenêtres de terminal ou appuyez sur `Ctrl+C` dans chacune.

### Utiliser MySQL à la place (optionnel)

La base MySQL doit s'appeler exactement `education_platform`. Avant de lancer `start.bat`, définissez les variables dans le même terminal CMD. Adaptez le port et les identifiants à l'instance MySQL sélectionnée dans PhpMyAdmin :

```bat
set "DB_ENGINE=mysql"
set "DB_NAME=education_platform"
set "DB_USER=root"
set "DB_PASSWORD="
set "DB_HOST=127.0.0.1"
set "DB_PORT=3306"
start.bat
```

Le port ci-dessus est un exemple : WAMP peut utiliser un autre port. Dans PowerShell, utilisez `$env:DB_ENGINE="mysql"` (et pareil pour les autres variables) avant `.\start.bat`.

### Backend (Django)

Pour lancer les étapes manuellement, depuis la racine du dépôt :

1. Créez l'environnement virtuel si nécessaire :
   ```bat
   python -m venv .venv
   ```

2. Activez-le dans l'invite de commande CMD :
   ```bat
   .venv\Scripts\activate.bat
   ```

   Pour PowerShell, utilisez :
   ```powershell
   .\.venv\Scripts\Activate.ps1
   ```

   Sur macOS ou Linux :
   ```sh
   source .venv/bin/activate
   ```

3. Installez les dépendances depuis la racine, où se trouve `requirements.txt` :
   ```bat
   python -m pip install -r requirements.txt
   ```

4. Placez-vous dans le dossier Django :
   ```bat
   cd back_side
   ```

5. Appliquez les migrations :
   ```bat
   python manage.py migrate --noinput
   ```

6. (Optionnel) Créez un superutilisateur pour l'interface d'administration Django :
   ```bat
   python manage.py createsuperuser
   ```

7. Lancez le serveur Django :
   ```bat
   python manage.py runserver 127.0.0.1:8000
   ```

### Frontend (Vue.js)

Dans un deuxième terminal, depuis la racine du dépôt :

1. Accédez au dossier frontend :
   ```bat
   cd font_side
   ```

2. Installez les dépendances :
   ```bat
   npm install
   ```

3. Lancez le serveur de développement Vue.js :
   ```bat
   npm run dev
   ```

## Utilisation
Une fois que les serveurs backend et frontend sont en cours d'exécution, accédez à `http://localhost:5173` dans votre navigateur.

Pour accéder à l'interface d'administration de Django, visitez `http://localhost:8000/admin` et connectez-vous avec les informations du superutilisateur, si vous en avez créé un.

### Autre informations utiles
Si le démarrage indique que le port `8000` ou `5173` est déjà utilisé, arrêtez les anciennes fenêtres Django/Vite avec `Ctrl+C`, puis relancez `start.bat`.

Il peut y avoir un problème lors de la déconnexion. Pour résoudre cela :
1. Ouvrez l'inspecteur de votre navigateur (clic droit → Inspecter).
2. Allez dans l'onglet "Application".
3. Sous la section "Storage", développez "Cookies" et sélectionnez le lien du site.
4. Supprimez les cookies "csrftoken" et "sessionid".
5. Vous pourrez maintenant vous déconnecter correctement.
