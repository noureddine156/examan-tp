# 🌍 Atlas Géographique

Application mobile Flutter pour découvrir les pays du monde avec leurs informations essentielles.

## 📱 Description

Atlas Géographique est une application éducative moderne permettant d'explorer différents pays du monde. L'application offre une interface intuitive et professionnelle pour consulter les informations géographiques, démographiques et culturelles de chaque pays.

## ✨ Fonctionnalités

- **Navigation fluide** entre les différentes pages
- **Interface moderne** avec Material Design 3
- **Animations Hero** pour une expérience utilisateur optimale
- **Gradient et ombres** pour un design professionnel
- **Responsive design** adapté à différentes tailles d'écran

## 📄 Pages du Projet

### 1. **Page d'Accueil (Welcome Page)**
**Fichier :** `lib/pages/welcome_page.dart`

**Description :**
- Point d'entrée principal de l'application
- Design moderne avec gradient bleu en arrière-plan
- Card centrale avec ombre et coins arrondis
- Image de bienvenue affichée en haut
- Deux boutons d'action principaux

**Composants :**
- Image de bienvenue (`images/welcom.jpeg`)
- Bouton "Explorer" pour accéder à la liste des pays
- Bouton "À propos" pour voir les informations de l'application
- Fond avec dégradé de couleurs bleu

**Navigation :**
- `Explorer` → Liste des Pays
- `À propos` → Page À Propos

---

### 2. **Page Liste des Pays (Countries Page)**
**Fichier :** `lib/pages/countries_page.dart`

**Description :**
- Affiche tous les pays disponibles dans l'application
- Liste scrollable avec cards pour chaque pays
- Menu drawer pour la navigation
- Indicateur de chargement pendant la récupération des données

**Composants :**
- **AppBar** : Titre "Liste des Pays" avec icône menu
- **Drawer (Menu latéral)** avec :
  - Header avec icône globe et titre
  - Option "Accueil" pour retourner à la page d'accueil
  - Option "À propos"
  - Option "Quitter"
- **Liste de pays** : Chaque carte affiche :
  - Drapeau du pays (70x50px)
  - Nom du pays
  - Capitale avec icône location
  - Flèche de navigation

**Chargement des données :**
- Lecture du fichier JSON : `assets/data/pays_info.json`
- Conversion en objets `Country` via le modèle
- Affichage avec CircularProgressIndicator pendant le chargement

**Navigation :**
- Clic sur un pays → Page de détails du pays

---

### 3. **Page Détails du Pays (Country Detail Page)**
**Fichier :** `lib/pages/country_detail_page.dart`

**Description :**
- Affiche les informations complètes d'un pays sélectionné
- Design immersif avec SliverAppBar expansible
- Cards d'information avec icônes colorées
- Animation Hero pour le drapeau

**Composants :**
- **SliverAppBar expansible** (280px) avec :
  - Drapeau en arrière-plan avec effet Hero
  - Titre du pays
  - Gradient bleu
- **Section Informations principales** avec 4 cards :
  - 🏙️ **Capitale** (bleu)
  - 👥 **Population** (vert) - formatée en millions
  - 🗺️ **Superficie** (orange) - en km² avec formatage des nombres
  - 🌐 **Langue officielle** (violet)
- **Section Informations complémentaires** :
  - Description de l'application
  - Note sur les données

**Fonctions utilitaires :**
- `formatPopulation(int pop)` : Convertit la population en millions
- `_formatNumber(int number)` : Ajoute des espaces pour les milliers
- `_buildInfoCard()` : Widget réutilisable pour les cards d'info

**Design :**
- Fond avec gradient bleu clair vers blanc
- Cards avec ombre légère et bordures colorées
- Icônes colorées pour chaque type d'information

---

### 4. **Page À Propos (About Page)**
**Fichier :** `lib/pages/about_page.dart`

**Description :**
- Présente l'application et le développeur
- Design moderne avec cards d'information
- Icône principale en cercle avec ombre

**Composants :**
- **AppBar** : Titre "À propos" centré
- **Icône globe** : Cercle bleu avec icône `public` (64px)
- **Titre** : "Atlas Géographique"
- **Version** : 1.0
- **3 Cards d'information** :
  - 👤 **Développeur** (bleu) : Noureddine Arbi
  - 💡 **Objectif** (orange) : Description de la finalité
  - ℹ️ **À propos** (vert) : Description de l'application
- **Bouton Retour** : Style élevé avec icône

**Design :**
- Fond avec gradient bleu clair
- Cards blanches avec icônes colorées dans des containers arrondis
- Ombres douces pour profondeur

---

### 5. **Application Principale (Main)**
**Fichier :** `lib/main.dart`

**Description :**
- Point d'entrée de l'application Flutter
- Configuration du thème et de la navigation

**Configuration :**
```dart
void main() {
  runApp(const AtlasApp());
}
```

**Thème personnalisé :**
- Material Design 3 activé
- Couleur principale : Bleu (blue.shade700)
- AppBar : Fond bleu avec texte blanc centré
- Cards : Élévation 3, coins arrondis
- Boutons : Padding personnalisé, coins arrondis 12px

**Routes de navigation :**
- `/` → WelcomePage (page par défaut)
- `/countries` → CountriesPage
- `/about` → AboutPage
- `/detail` → CountryDetailPage (avec arguments)

**Navigation dynamique :**
- `onGenerateRoute` pour passer les objets `Country` à la page de détails

---

## 🗂️ Structure des Données

### Modèle Country
**Fichier :** `lib/models/country.dart`

**Propriétés :**
- `name` (String) : Nom du pays
- `capital` (String) : Capitale
- `population` (int) : Nombre d'habitants
- `area` (int) : Superficie en km²
- `language` (String) : Langue(s) officielle(s)
- `flagAsset` (String) : Chemin vers l'image du drapeau

**Méthode :**
- `fromJson()` : Factory pour créer un objet depuis JSON

### Données JSON
**Fichier :** `assets/data/pays_info.json`

**Pays inclus :**
1. **France** - Paris - 67M hab - 551,695 km²
2. **Tunisie** - Tunis - 11.8M hab - 163,610 km²
3. **Maroc** - Rabat - 37M hab - 446,550 km²
4. **Canada** - Ottawa - 38M hab - 9,984,670 km²

---

## 📁 Structure du Projet

```
atlas_geo_arbi_noureddine/
├── lib/
│   ├── main.dart                 # Point d'entrée et configuration
│   ├── models/
│   │   └── country.dart          # Modèle de données pays
│   ├── pages/
│   │   ├── welcome_page.dart     # Page d'accueil
│   │   ├── countries_page.dart   # Liste des pays
│   │   ├── country_detail_page.dart # Détails d'un pays
│   │   └── about_page.dart       # À propos
│   └── data/
│       └── pays_info.json        # Données (legacy)
├── assets/
│   ├── data/
│   │   └── pays_info.json        # Données des pays
│   ├── canada-flag-png-large.png
│   ├── france-flag-png-large.png
│   ├── morocco-flag-png-large.png
│   └── tunisia-flag-png-large.png
├── images/
│   └── welcom.jpeg               # Image d'accueil
├── pubspec.yaml                  # Configuration et dépendances
└── README.md                     # Ce fichier
```

---

## 🎨 Design et Thème

### Palette de Couleurs
- **Primaire** : Bleu (#1976D2 - blue.shade700)
- **Secondaire** : Bleu clair (#90CAF9 - blue.shade200)
- **Fond** : Dégradés bleu clair vers blanc
- **Cartes** : Blanc avec ombres légères
- **Texte** : Noir 87%, Gris pour secondaire

### Composants Visuels
- **Cards** : BorderRadius 12-16px, élévation 3-4
- **Boutons** : BorderRadius 12px, padding vertical 14-16px
- **AppBar** : Transparente ou bleu foncé, titre centré
- **Images** : Coins arrondis 8-12px
- **Gradients** : Utilisés pour les fonds et headers

### Animations
- **Hero Animation** : Transition fluide du drapeau entre liste et détails
- **InkWell** : Effet de ripple sur les cartes cliquables
- **SliverAppBar** : Expansion/réduction au scroll

---

## 🚀 Installation et Lancement

### Prérequis
- Flutter SDK (version 3.9.2 ou supérieure)
- Dart SDK
- Un éditeur (VS Code, Android Studio)

### Installation
```bash
# Cloner le projet
cd atlas_geo_arbi_noureddine

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

### Plateformes supportées
- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

---

## 📦 Dépendances

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

---

## 🔧 Configuration Assets

Dans `pubspec.yaml` :
```yaml
flutter:
  uses-material-design: true
  assets:
    - images/
    - assets/
    - assets/data/
```

---

## 👨‍💻 Développeur

**Noureddine Arbi**

### Objectif du Projet
Créer une application éducative permettant de consulter des informations essentielles sur différents pays du monde de manière simple et intuitive.

---

## 📝 Améliorations Futures

### Fonctionnalités à ajouter
- [ ] Recherche de pays par nom
- [ ] Filtrage par continent
- [ ] Ajout de plus de pays
- [ ] Cartes interactives
- [ ] Partage d'informations
- [ ] Mode sombre
- [ ] Favoris
- [ ] Comparaison de pays
- [ ] Informations économiques
- [ ] Météo actuelle

### Améliorations techniques
- [ ] Base de données locale (SQLite)
- [ ] API externe pour données en temps réel
- [ ] Internationalisation (i18n)
- [ ] Tests unitaires et d'intégration
- [ ] Cache des images
- [ ] Optimisation des performances

---

## 📄 Licence

Ce projet est un projet éducatif développé par Noureddine Arbi.

---

## 🤝 Contribution

Les contributions sont les bienvenues ! N'hésitez pas à :
- Signaler des bugs
- Proposer de nouvelles fonctionnalités
- Améliorer la documentation
- Ajouter de nouveaux pays

---

## 📸 Captures d'écran

### Page d'Accueil
- Design moderne avec card centrale
- Gradient bleu en arrière-plan
- Image de bienvenue
- Boutons d'action stylés

### Liste des Pays
- Cards élégantes pour chaque pays
- Drapeaux affichés
- Menu drawer pour navigation
- Fond avec gradient

### Détails du Pays
- AppBar expansible avec drapeau
- Cards d'information colorées
- Icônes distinctives
- Formatage des nombres

### Page À Propos
- Présentation professionnelle
- Informations du développeur
- Design cohérent

---

## 📞 Contact

Pour toute question ou suggestion concernant le projet Atlas Géographique, n'hésitez pas à contacter le développeur.

---

**Version :** 1.0  
**Dernière mise à jour :** Novembre 2025  
**Framework :** Flutter 3.9.2+
