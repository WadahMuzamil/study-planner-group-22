# My Study Planner — Project Status

**Project:** My Study Planner  
**Course:** Mobile App Development (Dart & Flutter)  
**Institution:** UNILAK  
**Group:** 22

## Group Registration Numbers

- 26188/2024
- 25448/2024
- 23307/2023
- 19402/2022
- 16451/2020

## Overall Progress

- Completed: 5 of 5 phases
- Current status: Implementation and testing completed
- Current submission: Phases 1, 2, 3, 4, and 5

## Phase Progress

| Phase | Description | Status |
|---|---|---|
| Phase 1 | Static Screen | Completed |
| Phase 2 | Working List | Completed |
| Phase 3 | Statistics & Cards | Completed |
| Phase 4 | Second Screen | Completed |
| Phase 5 | Database Persistence | Completed |

## Completed Work

### Phase 1 — Static Screen

- Created the Flutter project.
- Built the static home screen.
- Added three sample study goal cards.
- Added the AppBar and Floating Action Button.

### Phase 2 — Working List

- Converted the screen into a StatefulWidget.
- Stored study goals in a List of Maps.
- Implemented adding, completing, and deleting goals.
- Used setState() to update the interface.
- Added visual feedback for completed goals.

### Phase 3 — Statistics & Cards

- Added three statistics cards.
- Calculated total hours using fold().
- Counted completed and remaining goals using where().
- Created a reusable StatCard StatelessWidget.
- Used Row and Expanded for equal card widths.
- Added an empty-state message.
- Verified that statistics update after goal changes.

### Phase 4 — Second Screen

- Created the AddGoalScreen.
- Added subject and study-hours input fields.
- Implemented input validation.
- Rejected empty subjects and invalid study hours.
- Used Navigator.push() and Navigator.pop().
- Used async/await to receive new goals.
- Disposed of TextEditingControllers.
- Verified that new goals appear and statistics update.

### Phase 5 — Database Persistence

- Added sqflite and path dependencies.
- Created database_helper.dart to keep database operations separate from the UI.
- Created the SQLite goals table.
- Implemented database initialization, insertion, loading, updating, and deletion.
- Saved and restored the completion status of each goal.
- Loaded saved goals when the app starts.
- Verified that newly added goals remain after restarting the app.
- Verified that completed goals retain their status.
- Verified that deleted goals remain deleted.
- Confirmed that the app passes flutter analyze with no issues.

## Documentation

- [x] Phase 1 screenshot saved.
- [x] Phase 2 before-toggle screenshot saved.
- [x] Phase 2 after-toggle screenshot saved.
- [x] Phase 3 initial statistics screenshot saved.
- [x] Phase 3 completed-goal screenshot saved.
- [x] Phase 3 updated statistics screenshot saved.
- [x] Phase 3 empty-state screenshot saved.
- [x] Phase 4 Add Goal screen screenshot saved.
- [x] Phase 4 validation screenshot saved.
- [x] Phase 4 goal-added screenshot saved.
- [x] Phase 5 goal-added screenshot saved.
- [x] Phase 5 persistence-after-restart screenshot saved.
- [x] Phase 5 completed-goal screenshot saved.
- [x] Phase 5 deleted-goal screenshot saved.
- [x] README.md updated.
- [x] STATUS.md updated.

## Final Verification

- [x] All five phases implemented.
- [x] App tested successfully.
- [x] flutter analyze reports no issues.
- [x] SQLite persistence tested after app restart.

**Last updated:** 28 November 2026
