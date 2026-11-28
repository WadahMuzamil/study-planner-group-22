# My Study Planner

A Flutter application developed for the Mobile App Development (Dart & Flutter) course at the University of Lay Adventists of Kigali (UNILAK).

The application helps students organize study goals by subject, planned study hours, and completion status. Study goals are stored locally using SQLite, so they remain available after the app is closed and reopened.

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
- SQLite
- sqflite
- path
- Visual Studio Code

## Completed Phases

### Phase 1 — Static Screen

- Created the initial application interface.
- Used MaterialApp and Scaffold.
- Added an AppBar titled "My Study Planner".
- Displayed a heading and three hard-coded study-goal cards.
- Added a FloatingActionButton.
- Used a StatelessWidget.

### Phase 2 — Working List

- Converted the home screen into a StatefulWidget.
- Stored study goals in a List of Maps.
- Used ListView.builder to display goals dynamically.
- Added functionality to add sample goals.
- Added functionality to mark goals as completed.
- Added functionality to delete goals.
- Used setState() to update the interface.
- Displayed completed goals with a strikethrough.

### Phase 3 — Statistics & Cards

- Added a statistics summary row with three cards.
- Displayed total study hours, completed goals, and remaining goals.
- Used fold() to calculate total study hours.
- Used where() to count completed and remaining goals.
- Created a reusable StatCard StatelessWidget.
- Used Row and Expanded to distribute the cards evenly.
- Added an empty-state message when no goals exist.
- Updated statistics automatically after adding, completing, or deleting goals.

### Phase 4 — Second Screen

- Created a separate AddGoalScreen.
- Added subject and study-hours TextFields.
- Used TextEditingControllers to manage input.
- Validated that the subject is not empty.
- Validated that study hours are numeric and greater than zero.
- Displayed an error message for invalid input.
- Used Navigator.push() to open the Add Goal screen.
- Used Navigator.pop() to return the new goal.
- Used async/await to receive the returned goal.
- Disposed of both TextEditingControllers.
- Updated the main screen and statistics after adding a goal.

### Phase 5 — Database Persistence

- Added SQLite support using sqflite and path.
- Created a separate DatabaseHelper class in database_helper.dart.
- Created the goals table with id, subject, hours, and done fields.
- Inserted the initial sample goals when the database is first created.
- Loaded saved goals from SQLite when the app starts.
- Saved newly added goals in the database.
- Updated completion status in the database.
- Deleted goals from the database when removed from the app.
- Converted the done value between Dart bool and SQLite integer.
- Used async/await for database operations.
- Verified that goals and completion status remain saved after closing and reopening the app.

## Screenshots

### Phase 1 — Static Screen

![Phase 1](screenshots/phase1.png)

### Phase 2 — Before Toggling

![Phase 2 Before](screenshots/phase2_before.png)

### Phase 2 — After Toggling

![Phase 2 After](screenshots/phase2_after.png)

### Phase 3 — Initial Statistics

![Phase 3 Initial](screenshots/phase3_initial.png)

### Phase 3 — Completed Goal

![Phase 3 Completed](screenshots/phase3_completed.png)

### Phase 3 — Updated Statistics

![Phase 3 Updated](screenshots/phase3_updated.png)

### Phase 3 — Empty State

![Phase 3 Empty](screenshots/phase3_empty.png)

### Phase 4 — Add Goal Screen

![Phase 4 Add Screen](screenshots/phase4_add_screen.png)

### Phase 4 — Input Validation

![Phase 4 Validation](screenshots/phase4_validation.png)

### Phase 4 — Goal Added

![Phase 4 Goal Added](screenshots/phase4_goal_added.png)

### Phase 5 — Goal Added

![Phase 5 Goal Added](screenshots/phase5_goal_added.png)

### Phase 5 — Data Persistence After Restart

![Phase 5 Persistence](screenshots/phase5_persistence.png)

### Phase 5 — Completed Goal

![Phase 5 Completed](screenshots/phase5_completed.png)

### Phase 5 — Deleted Goal

![Phase 5 Deleted](screenshots/phase5_deleted.png)

## Project Progress

| Phase | Description | Status |
|---|---|---|
| 1 | Static Screen | Completed |
| 2 | Working List | Completed |
| 3 | Statistics & Cards | Completed |
| 4 | Second Screen | Completed |
| 5 | Database Persistence | Completed |

## Repository

[GitHub Repository](https://github.com/WadahMuzamil/study-planner-group-22)

## Institution

University of Lay Adventists of Kigali (UNILAK)

**Course:** Mobile App Development (Dart & Flutter)
