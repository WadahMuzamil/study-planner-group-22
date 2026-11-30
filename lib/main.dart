import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart' hide FirebaseService;

import 'firebase_options.dart';
import 'firebase_service.dart';
import 'database_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Transfer existing SQLite goals before switching to Firestore.
  final localGoals = await DatabaseHelper.instance.getGoals();

  await FirebaseService.instance.migrateLocalGoals(localGoals);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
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
  List<Map<String, dynamic>> goals = [];
  bool isLoading = true;

  int get totalHours {
    return goals.fold(0, (sum, goal) => sum + (goal['hours'] as int));
  }

  int get completedGoals {
    return goals.where((goal) => goal['done'] == true).length;
  }

  int get remainingGoals {
    return goals.where((goal) => goal['done'] == false).length;
  }

  // Load goals from Firestore.
  Future<void> loadGoals() async {
    try {
      final savedGoals = await FirebaseService.instance.getGoals();

      if (!mounted) return;

      setState(() {
        goals = savedGoals;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not load goals: $e')));
    }
  }

  @override
  void initState() {
    super.initState();
    loadGoals();
  }

  // Add a goal to Firestore.
  Future<void> addGoal() async {
    final Map<String, dynamic>? newGoal =
        await Navigator.push<Map<String, dynamic>>(
          context,
          MaterialPageRoute(builder: (context) => const AddGoalScreen()),
        );

    if (newGoal == null) return;

    try {
      final id = await FirebaseService.instance.insertGoal(newGoal);

      if (!mounted) return;

      setState(() {
        newGoal['id'] = id;
        goals.add(newGoal);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not save goal: $e')));
    }
  }

  // Change goal completion status in Firestore.
  Future<void> toggleGoal(int index) async {
    final id = goals[index]['id'] as String;
    final newStatus = !(goals[index]['done'] as bool);

    try {
      await FirebaseService.instance.updateGoal(id, newStatus);

      if (!mounted) return;

      setState(() {
        goals[index]['done'] = newStatus;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not update goal: $e')));
    }
  }

  // Delete a goal from Firestore.
  Future<void> deleteGoal(int index) async {
    final id = goals[index]['id'] as String;

    try {
      await FirebaseService.instance.deleteGoal(id);

      if (!mounted) return;

      setState(() {
        goals.removeAt(index);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not delete goal: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Study Planner')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Study Goals',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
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
                            onTap: () => toggleGoal(index),
                            leading: Checkbox(
                              value: goal['done'] as bool,
                              onChanged: (value) {
                                if (value != null) {
                                  toggleGoal(index);
                                }
                              },
                            ),
                            title: Text(
                              goal['subject'] as String,
                              style: TextStyle(
                                decoration: goal['done'] == true
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            subtitle: Text('${goal['hours']} hours'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => deleteGoal(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: isLoading ? null : addGoal,
        child: const Icon(Icons.add),
      ),
    );
  }
}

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

class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  final TextEditingController subjectController = TextEditingController();

  final TextEditingController hoursController = TextEditingController();

  void saveGoal() {
    final subject = subjectController.text.trim();
    final hours = int.tryParse(hoursController.text.trim());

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

    final newGoal = {'subject': subject, 'hours': hours, 'done': false};

    Navigator.pop(context, newGoal);
  }

  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Goal')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: 'Subject',
                hintText: 'Enter subject name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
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
