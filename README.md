# 📻 Streaming MVC — Application de streaming radio

## 🎯 Objectif
Réalisation d’une application mobile en **architecture MVC stricte** avec Flutter.

## 📂 Structure du projet

```
lib/
├── models/           # 📦 Modèles (Dart pur, sans import Flutter)
│   └── emission.dart
├── controllers/      # 🎮 Contrôleurs (coordination)
│   └── emission_controller.dart
├── views/            # 🖼️ Vues (interface uniquement)
│   ├── home_page.dart
│   ├── carte_emission.dart
│   └── detail_page.dart
└── main.dart
```

## 🔀 Rôles de l’architecture MVC
- **📦 Modèle** : Contient les données et la logique métier, ne sait pas qu’il existe une interface
- **🎮 Contrôleur** : Fait le lien entre le Modèle et la Vue, gère l’état
- **🖼️ Vue** : Affiche les éléments et capture les interactions utilisateur, sans logique métier

## 🛠️ Technologies utilisées
- Flutter
- Dart
- Provider
- Git / GitHub

## 🧪 Tests unitaires
Les tests permettent de vérifier le Modèle **sans lancer d’émulateur** :
```bash
flutter test
```

## ▶️ Lancer le projet
```bash
flutter pub get
flutter run
```
