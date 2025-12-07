# Instructions de Configuration et d'Installation

Ce document contient les étapes nécessaires pour configurer et exécuter l'application Flutter **Movie Match App**.

## 1. Prérequis

Assurez-vous d'avoir les éléments suivants installés et configurés :

*   **Flutter SDK** : Version 3.0.0 ou supérieure.
*   **IDE** : Visual Studio Code ou Android Studio avec les plugins Flutter/Dart.
*   **Compte Firebase** : Un compte Google pour créer un projet Firebase.
*   **FlutterFire CLI** : L'outil de ligne de commande FlutterFire pour la configuration de Firebase. Installez-le avec :
    ```bash
    dart pub global activate flutterfire_cli
    ```

## 2. Configuration du Projet

1.  **Dézipper le projet** : Extrayez le contenu du fichier `project.zip`.
2.  **Accéder au répertoire** : Ouvrez un terminal et naviguez jusqu'au répertoire `movie_match_app`.
    ```bash
    cd movie_match_app
    ```
3.  **Installer les dépendances** : Exécutez la commande pour télécharger tous les packages nécessaires (Firebase, http, provider, etc.).
    ```bash
    flutter pub get
    ```

## 3. Configuration de Firebase

L'application utilise **Firebase Authentication** et **Cloud Firestore**.

### Étape 3.1 : Création du Projet Firebase

1.  Allez sur la [console Firebase](https://console.firebase.google.com/).
2.  Créez un nouveau projet.
3.  Dans votre nouveau projet, activez les services suivants :
    *   **Authentication** : Allez dans l'onglet *Build* -> *Authentication* et activez le fournisseur **Email/Password**.
    *   **Firestore Database** : Allez dans l'onglet *Build* -> *Firestore Database* et créez une base de données en mode **Production** (ou Test, si vous comprenez les règles de sécurité).

### Étape 3.2 : Configuration de l'Application Flutter

1.  **Connectez-vous à Firebase** : Dans votre terminal (assurez-vous d'être dans le répertoire `movie_match_app`), connectez-vous à Firebase :
    ```bash
    firebase login
    ```
2.  **Configurez FlutterFire** : Exécutez la commande de configuration pour lier votre projet Flutter à votre projet Firebase.
    ```bash
    flutterfire configure
    ```
    *   Suivez les instructions, sélectionnez votre projet Firebase et les plateformes que vous souhaitez prendre en charge (Android, iOS, Web, etc.).
3.  **Fichier `firebase_options.dart`** : Cette commande générera automatiquement le fichier `lib/firebase_options.dart` qui contient toutes les clés de configuration nécessaires. **Ce fichier doit remplacer le fichier `lib/firebase_options.dart` existant dans le projet.**

### Étape 3.3 : Règles Firestore

Pour que l'application fonctionne correctement, vous devez définir des règles de sécurité pour Firestore.

1.  Dans la console Firebase, allez dans *Firestore Database* -> *Rules*.
2.  Remplacez les règles existantes par les suivantes :

    ```firestore
    rules_version = '2';
    service cloud.firestore {
      match /databases/{database}/documents {
        // Users collection
        match /users/{userId} {
          // Allow read access to all users for the matching feature
          allow read: if request.auth != null;
          // Allow create/update only if the user is authenticated and the ID matches
          allow create, update: if request.auth != null && request.auth.uid == userId;
        }

        // Admin Movies collection
        match /admin_movies/{movieId} {
          // Allow read access to all
          allow read: if true;
          // Allow write access only to an admin user (you will need to add an 'isAdmin' field to the user document)
          // For simplicity in this mini-project, we'll allow authenticated users to write, 
          // but in a real app, you'd check for the 'isAdmin' field.
          allow write: if request.auth != null; 
        }
      }
    }
    ```

## 4. Configuration de l'API TMDb

L'application utilise l'API The Movie Database (TMDb) pour les données de films.

1.  **Obtenez une clé API** : Inscrivez-vous sur [The Movie Database (TMDb)](https://www.themoviedb.org/) et obtenez une clé API (v3).
2.  **Mettez à jour le code** : Ouvrez le fichier `lib/services/movie_service.dart` et remplacez le placeholder `YOUR_TMDB_API_KEY` par votre clé API :

    ```dart
    // lib/services/movie_service.dart
    static const String _apiKey = 'VOTRE_CLE_API_TMDB_ICI'; 
    ```

## 5. Exécution de l'Application

1.  Connectez un appareil ou démarrez un émulateur/simulateur.
2.  Exécutez l'application :
    ```bash
    flutter run
    ```

---

## Note Importante sur l'Administrateur

**Le premier utilisateur à s'inscrire dans l'application sera automatiquement désigné comme administrateur** (`isAdmin: true` dans Firestore). Cet utilisateur aura accès à l'onglet **Admin** pour ajouter des films et désactiver d'autres utilisateurs.

---

## Structure du Projet

Le projet est structuré comme suit :

*   `lib/main.dart` : Point d'entrée de l'application.
*   `lib/models/` : Modèles de données (`UserModel`, `MovieModel`).
*   `lib/services/` : Logique métier et interaction avec les services externes (`AuthService`, `UserService`, `MovieService`, `MatchService`).
*   `lib/providers/` : Gestion de l'état (`UserProvider`).
*   `lib/screens/` : Écrans de l'interface utilisateur.
*   `lib/widgets/` : Composants réutilisables.
