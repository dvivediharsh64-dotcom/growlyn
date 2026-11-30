// File: my_habits_page.dart
import 'package:flutter/material.dart';

class MyHabitsPage extends StatefulWidget {
  const MyHabitsPage({super.key});

  @override
  State<MyHabitsPage> createState() => _MyHabitsPageState();
}

class _MyHabitsPageState extends State<MyHabitsPage> {
  // Sample initial habits data
  final List<Habit> _habits = [
    Habit(
      id: '1',
      name: 'Morning Meditation',
      value: 'Daily, 15 min',
      isGood: true,
    ),
    Habit(
      id: '2',
      name: 'Workout',
      value: '3 times/week',
      isGood: true,
    ),
    Habit(
      id: '3',
      name: 'Social Media',
      value: 'Limited to 1h/day',
      isGood: false,
    ),
    Habit(
      id: '4',
      name: 'Late Sleeping',
      value: 'After midnight',
      isGood: false,
    ),
  ];

  String? _editingHabitId;
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    // Initialize controllers
    for (var habit in _habits) {
      _controllers[habit.id] = TextEditingController(text: habit.name);
    }
  }

  @override
  void dispose() {
    // Dispose all controllers
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _toggleEdit(Habit habit) {
    setState(() {
      if (_editingHabitId == habit.id) {
        // Save changes
        _habits.firstWhere((h) => h.id == habit.id).name = 
            _controllers[habit.id]!.text;
        _editingHabitId = null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('"${habit.name}" updated'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        // Start editing
        _editingHabitId = habit.id;
      }
    });
  }

  void _deleteHabit(Habit habit) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Habit'),
        content: Text('Are you sure you want to delete "${habit.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _habits.remove(habit);
                _controllers.remove(habit.id);
                if (_editingHabitId == habit.id) {
                  _editingHabitId = null;
                }
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('"${habit.name}" deleted'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Separate good and bad habits
    final goodHabits = _habits.where((h) => h.isGood).toList();
    final badHabits = _habits.where((h) => !h.isGood).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Habits", 
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/AddHabitPage'),
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Good Habits Section
            _buildSectionHeader('GOOD HABITS', Colors.green),
            const SizedBox(height: 8),
            _buildHabitsList(goodHabits),
            const SizedBox(height: 32),
            
            // Bad Habits Section
            _buildSectionHeader('BAD HABITS', Colors.red),
            const SizedBox(height: 8),
            _buildHabitsList(badHabits),
            
            // Empty state
            if (_habits.isEmpty) _buildEmptyState(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: color,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildHabitsList(List<Habit> habits) {
    if (habits.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Center(
          child: Text(
            "No habits yet",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: habits.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) => _buildHabitCard(habits[index]),
    );
  }

  Widget _buildHabitCard(Habit habit) {
    final isEditing = _editingHabitId == habit.id;
    
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Habit icon
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: habit.isGood 
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                habit.isGood ? Icons.check_circle_outline : Icons.warning_amber_outlined,
                color: habit.isGood ? Colors.green : Colors.red,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            
            // Habit details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Habit name (editable when editing)
                  if (isEditing)
                    TextField(
                      controller: _controllers[habit.id],
                      style: Theme.of(context).textTheme.bodyLarge,
                      decoration: const InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      autofocus: true,
                    )
                  else
                    Text(
                      habit.name,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  
                  // Habit value
                  Text(
                    habit.value,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            
            // Action buttons
            Row(
              children: [
                // Edit/Save button
                IconButton(
                  icon: Icon(
                    isEditing ? Icons.save : Icons.edit_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: () => _toggleEdit(habit),
                ),
                
                // Delete button
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () => _deleteHabit(habit),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 40),
          Icon(
            Icons.auto_awesome_mosaic_outlined,
            size: 80,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
          ),
          const SizedBox(height: 24),
          Text(
            "No habits yet",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            "Start by adding your first habit!",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/AddHabitPage'),
            child: const Text('Add Your First Habit'),
          ),
        ],
      ),
    );
  }
}

class Habit {
  final String id;
  String name;
  final String value;
  final bool isGood;

  Habit({
    required this.id,
    required this.name,
    required this.value,
    required this.isGood,
  });
}