# WaowoShop (Flutter)

Application mobile e-commerce minimaliste inspirée d'Amazon.

Fonctionnalités incluses (implémentation locale SQLite):
- Page d'accueil avec catégories, recherche et recommandations
- Authentification (inscription, connexion, mot de passe oublié)
- Gestion profil et historique commandes
- Catalogue produits avec filtres simples
- Panier avec calcul du total
- Paiement simulé (mock checkout)
- Suivi des commandes (statuts)

Pré-requis
- Flutter SDK installé (>= 3.0)
- Android SDK + émulateur ou téléphone Android

Installation
```bash
cd waowoshop_flutter
flutter pub get
```
Run (dev)
```bash
flutter run
```

Générer APK
```bash
flutter build apk --release
```
L'APK sera disponible dans `build/app/outputs/flutter-apk/app-release.apk` et installable sur Android.

Notes
- La base de données SQLite est pré-remplie avec 20 produits fictifs au premier démarrage.
- Pour utiliser Firebase (auth/realtime), remplacer `db_helper` et les repositories par l'implémentation Firebase.

Structure principale
- `lib/` : code source
  - `data/` : accès DB
  - `models/` : entités
  - `repositories/` : logique d'accès aux données
  - `viewmodels/` : providers (ChangeNotifier)
  - `ui/` : écrans et widgets

Si vous souhaitez que j'intègre Firebase à la place de SQLite, dites-le et je l'ajouterai ainsi que les instructions de configuration.