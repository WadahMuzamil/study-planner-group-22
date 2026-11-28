import 'package:flutter/material.dart';

import 'database_helper.dart';

// LOGIC: Start the database before opening the app
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.instance.database;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // STATIC: Main application
    return MaterialApp(
      title: 'My Study Planner',
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // LOGIC: Store study goals
  List<Map<String, dynamic>> goals = [];

  bool isLoading = true;

  // LOGIC: Calculate total study hours
  int get totalHours {
    return goals.fold(0, (sum, goal) => sum + (goal['hours'] as int));
  }

  // LOGIC: Count completed goals
  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }

  // LOGIC: Count remaining goals
  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // LOGIC: Load goals from the database
  Future<void> loadGoals() async {
    List<Map<String, dynamic>> savedGoals = await DatabaseHelper.instance
        .getGoals();

    if (!mounted) return;

    setState(() {
      goals = savedGoals;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();

    // CONNECTION: Load saved goals when the screen starts
    loadGoals();
  }

  // LOGIC: Open the Add Goal screen
  Future<void> addGoal() async {
    final Map<String, dynamic>? newGoal =
        await Navigator.push<Map<String, dynamic>>(
          context,
          MaterialPageRoute(builder: (context) => const AddGoalScreen()),
        );

    if (newGoal == null) return;

    // LOGIC: Save the new goal in the database
    int id = await DatabaseHelper.instance.insertGoal(newGoal);

    if (!mounted) return;

    setState(() {
      newGoal['id'] = id;
      goals.add(newGoal);
    });
  }

  // LOGIC: Change a goal's completion status
  Future<void> toggleGoal(int index) async {
    int id = goals[index]['id'];
    bool newStatus = !goals[index]['done'];

    await DatabaseHelper.instance.updateGoal(id, newStatus);

    if (!mounted) return;

    setState(() {
      goals[index]['done'] = newStatus;
    });
  }

  // LOGIC: Delete a goal
  Future<void> deleteGoal(int index) async {
    int id = goals[index]['id'];

    await DatabaseHelper.instance.deleteGoal(id);

    if (!mounted) return;

    setState(() {
      goals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    // STATIC: Main screen
    return Scaffold(
      // STATIC: AppBar
      appBar: AppBar(title: const Text('My Study Planner')),

      // STATIC: Screen body
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STATIC: Heading
            const Text(
              'My Study Goals',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            // STATIC: Statistics summary row
            Row(
              children: [
                Expanded(
                  child: StatCard(title: 'Total Hours', value: '$totalHours'),
                ),
                Expanded(
                  child: StatCard(title: 'Completed', value: '$completedGoals'),
                ),
                Expanded(
                  child: StatCard(title: 'Remaining', value: '$remainingGoals'),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // CONNECTION 1: Connect goal data to the screen
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : goals.isEmpty
                  ? const Center(
                      child: Text(
                        'No study goals yet. Add a new goal!',
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      itemCount: goals.length,
                      itemBuilder: (context, index) {
                        final goal = goals[index];

                        return Card(
                          child: ListTile(
                            // CONNECTION 2: Connect actions to logic
                            onTap: () {
                              toggleGoal(index);
                            },

                            leading: Checkbox(
                              value: goal['done'],
                              onChanged: (value) {
                                if (value != null) {
                                  toggleGoal(index);
                                }
                              },
                            ),

                            title: Text(
                              goal['subject'],
                              style: TextStyle(
                                decoration: goal['done']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),

                            subtitle: Text('${goal['hours']} hours'),

                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                deleteGoal(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      // STATIC: Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: isLoading ? null : addGoal,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// STATIC: Reusable statistics card
class StatCard extends StatelessWidget {
  final String title;
  final String value;

  const StatCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// STATIC: Second screen for adding a new goal
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  // LOGIC: Controllers for the input fields
  final TextEditingController subjectController = TextEditingController();

  final TextEditingController hoursController = TextEditingController();

  // LOGIC: Validate input and save the new goal
  void saveGoal() {
    String subject = subjectController.text.trim();
    int? hours = int.tryParse(hoursController.text.trim());

    if (subject.isEmpty || hours == null || hours <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a subject and valid hours greater than 0.',
          ),
        ),
      );
      return;
    }

    // LOGIC: Create the new goal
    Map<String, dynamic> newGoal = {
      'subject': subject,
      'hours': hours,
      'done': false,
    };

    // CONNECTION: Return the goal to the home screen
    Navigator.pop(context, newGoal);
  }

  // LOGIC: Dispose controllers when the screen closes
  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // STATIC: Add Goal screen
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Goal')),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // STATIC: Subject input field
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject',
                hintText: 'Enter subject name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // STATIC: Study hours input field
            TextField(
              controller: hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Study Hours',
                hintText: 'Enter number of hours',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            // CONNECTION: Save button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveGoal,
                child: const Text('Save Goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
