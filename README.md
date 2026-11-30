
# My Study Planner

A Flutter application developed for the Mobile App Development (Dart & Flutter) course at the University of Lay Adventists of Kigali (UNILAK).

The application helps students organize study goals by subject, planned study hours, and completion status. Firebase Cloud Firestore is used to store study goals online.

## Group Members

| Registration Number |
|---|
| 26188/2024 |
| 25448/2024 |
| 23307/2023 |
| 19402/2022 |
| 16451/2020 |

## Technologies Used

- Flutter
- Dart
- Material Design
- Firebase Core
- Cloud Firestore
- Visual Studio Code

## Project Phases

### Phase 1 — Static Screen

- Created the initial application interface.
- Added an AppBar titled My Study Planner.
- Displayed three sample study-goal cards.
- Added a FloatingActionButton.
- Used StatelessWidget.

### Phase 2 — Working List

- Converted the home screen into a StatefulWidget.
- Stored study goals in a List of Maps.
- Implemented adding new goals.
- Implemented marking goals as completed.
- Implemented deleting goals.
- Used setState() to update the interface.
- Displayed completed goals with a strikethrough.

### Phase 3 — Statistics & Cards

- Added three statistics cards:
  - Total study hours
  - Completed goals
  - Remaining goals
- Used fold() to calculate total study hours.
- Used where() to count completed and remaining goals.
- Created a reusable StatCard widget.
- Added an empty-state message.
- Updated statistics whenever goals change.

### Phase 4 — Second Screen

- Created a separate AddGoalScreen.
- Added subject and study-hours input fields.
- Used TextEditingControllers.
- Implemented input validation.
- Used Navigator.push() and Navigator.pop().
- Used async/await to receive new goals.
- Disposed of the controllers when the screen closes.

### Phase 5 — Firebase Database

- Initialized Firebase using firebase_core.
- Connected the application to Firebase project study-planner-5404c.
- Used Cloud Firestore as the database.
- Stored study goals in the goals collection.
- Implemented loading, adding, updating, and deleting goals.
- Used Firestore document IDs to identify goals.
- Verified that saved goals remain available after restarting the application.

## Firebase Configuration

- Firebase Project ID: study-planner-5404c
- Firestore Collection: goals
- Document fields: subject, hours, done
- Firebase configuration: lib/firebase_options.dart
- Android configuration: android/app/google-services.json

## Screenshots

Project screenshots are available in the screenshots folder.

## Project Progress

| Phase | Description | Status |
|---|---|---|
| 1 | Static Screen | Completed |
| 2 | Working List | Completed |
| 3 | Statistics & Cards | Completed |
| 4 | Second Screen | Completed |
| 5 | Firebase Database | Completed |

## Repository

https://github.com/WadahMuzamil/study-planner-group-22

## Institution

University of Lay Adventists of Kigali (UNILAK)

Course: Mobile App Development (Dart & Flutter)
