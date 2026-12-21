# Horaire des cours — Sujet 14 (TP Flutter L3 Informatique)

## Membres du groupe
- SHAMBA MIKOBI DAVID
- MAVOKA MAYAKASA DANIEL
- MATSHIMBA KASENDWE MARDOCHEE

## Sujet
**Sujet 14 : Horaire des cours**
Application Flutter (architecture MVVM) permettant d'enregistrer les cours de la semaine avec la salle et l'heure, sauvegardes localement via `shared_preferences`. L'ecran d'accueil affiche automatiquement le **prochain cours selon l'heure actuelle**.

## Architecture MVVM
- `lib/models/` : Modele `Course` et serialisation JSON.
- `lib/viewmodels/` : `CourseViewModel` (gestion d'etat, persistance et regle `getNextCourse`).
- `lib/views/` : `HomeScreen` et `AddCourseScreen`.
- `test/` : Tests unitaires sur le calcul du prochain cours.

## Lancer le projet
```bash
flutter pub get
flutter test
flutter run
```

## Generer l'APK
```bash
flutter build apk --release
```
