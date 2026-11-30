import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddHabitPage extends StatefulWidget {
  const AddHabitPage({super.key});

  @override
  State<AddHabitPage> createState() => _AddHabitPageState();
}

class _AddHabitPageState extends State<AddHabitPage> {
  // Form state
  bool _isPositiveHabit = true;
  final TextEditingController _nameController = TextEditingController();
  int _impactValue = 5;
  String? _selectedCategory;
  final TextEditingController _descriptionController = TextEditingController();
  bool _isReminderEnabled = false;
  TimeOfDay? _reminderTime;
  bool _isDaily = true;
  final List<bool> _selectedDays = List.filled(7, false);
  bool _showAdvancedOptions = false;

  // Categories
  final List<String> _categories = [
    'Physical',
    'Mental',
    'Nutrition',
    'Social',
    'Financial',
    'Productivity',
    'Other'
  ];

  // Days of week
  final List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  // Map UI categories to DB categories
  String _mapCategoryToDb(String uiCategory) {
    switch (uiCategory) {
      case 'Physical':
        return 'physical';
      case 'Mental':
        return 'mental';
      case 'Nutrition':
        return 'nutrition';
      case 'Social':
        return 'social';
      case 'Financial':
        return 'financial';
      case 'Productivity':
        return 'productivity';
      case 'Other':
      default:
        return 'other';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Habit'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveHabit,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Habit Type Toggle
              _buildHabitTypeToggle(),
              const SizedBox(height: 24),
              
              // Habit Name
              _buildHabitNameField(),
              const SizedBox(height: 24),
              
              // Impact Value
              _buildImpactValueSelector(),
              const SizedBox(height: 24),
              
              // Category Dropdown
              _buildCategoryDropdown(),
              const SizedBox(height: 24),
              
              // Advanced Options Toggle
              _buildAdvancedOptionsToggle(),
              const SizedBox(height: 16),
              
              // Advanced Options
              if (_showAdvancedOptions) ...[
                _buildDescriptionField(),
                const SizedBox(height: 24),
                _buildReminderSection(),
                const SizedBox(height: 24),
                _buildScheduleSection(),
                const SizedBox(height: 24),
              ],
              
              // Save Button
              _buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHabitTypeToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ChoiceChip(
          label: const Text('Positive Habit', style: TextStyle(color: Colors.white)),
          selected: _isPositiveHabit,
          selectedColor: Colors.green,
          onSelected: (selected) => setState(() => _isPositiveHabit = selected),
          backgroundColor: Colors.grey[300],
          labelPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        ),
        const SizedBox(width: 16),
        ChoiceChip(
          label: const Text('Negative Habit', style: TextStyle(color: Colors.white)),
          selected: !_isPositiveHabit,
          selectedColor: Colors.red,
          onSelected: (selected) => setState(() => _isPositiveHabit = !selected),
          backgroundColor: Colors.grey[300],
          labelPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        ),
      ],
    );
  }

  Widget _buildHabitNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Habit Name',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            hintText: 'e.g. Meditation, Smoking, Exercise...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter a habit name';
            }
            if (value.length < 3) {
              return 'Habit name must be at least 3 characters';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildImpactValueSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Growth Impact Value',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () {
                if (_impactValue > (_isPositiveHabit ? 1 : -20)) {
                  setState(() => _impactValue -= 1);
                }
              },
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: _isPositiveHabit ? Colors.green[50] : Colors.red[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isPositiveHabit ? Colors.green : Colors.red,
                ),
              ),
              child: Text(
                '${_isPositiveHabit ? '+' : ''}$_impactValue',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _isPositiveHabit ? Colors.green : Colors.red,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () {
                if (_impactValue < (_isPositiveHabit ? 20 : -1)) {
                  setState(() => _impactValue += 1);
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'How much does this habit impact your growth?',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildCategoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: _selectedCategory,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          hint: const Text('Select a category'),
          items: _categories.map((category) {
            return DropdownMenuItem(
              value: category,
              child: Text(category),
            );
          }).toList(),
          onChanged: (value) => setState(() => _selectedCategory = value),
          validator: (value) {
            if (value == null) {
              return 'Please select a category';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildAdvancedOptionsToggle() {
    return InkWell(
      onTap: () => setState(() => _showAdvancedOptions = !_showAdvancedOptions),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _showAdvancedOptions ? 'Hide Advanced Options' : 'Show Advanced Options',
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(
            _showAdvancedOptions ? Icons.expand_less : Icons.expand_more,
            color: Theme.of(context).colorScheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description (Optional)',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _descriptionController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Describe your habit...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.all(16),
          ),
          maxLength: 300,
        ),
      ],
    );
  }

  Widget _buildReminderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Reminder',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(width: 16),
            Switch(
              value: _isReminderEnabled,
              onChanged: (value) => setState(() => _isReminderEnabled = value),
            ),
          ],
        ),
        if (_isReminderEnabled) ...[
          const SizedBox(height: 12),
          InkWell(
            onTap: _selectReminderTime,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _reminderTime == null
                        ? 'Select Time'
                        : DateFormat.jm().format(
                            DateTime(2023, 1, 1, _reminderTime!.hour, _reminderTime!.minute),
                          ),
                    style: TextStyle(
                      color: _reminderTime == null ? Colors.grey : Colors.black,
                    ),
                  ),
                  const Icon(Icons.access_time),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildScheduleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Schedule Daily?',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(width: 16),
            Switch(
              value: _isDaily,
              onChanged: (value) => setState(() => _isDaily = value),
            ),
          ],
        ),
        if (!_isDaily) ...[
          const SizedBox(height: 12),
          Text(
            'Select Days:',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(7, (index) {
              return FilterChip(
                label: Text(_days[index]),
                selected: _selectedDays[index],
                onSelected: (selected) {
                  setState(() {
                    _selectedDays[index] = selected;
                  });
                },
                selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                labelStyle: TextStyle(
                  color: _selectedDays[index]
                      ? Theme.of(context).colorScheme.primary
                      : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(
                    color: _selectedDays[index]
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                ),
              );
            }),
          ),
        ],
      ],
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _saveHabit,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Save Habit',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  Future<void> _selectReminderTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() => _reminderTime = picked);
    }
  }

  Future<void> _saveHabit() async {
    // Validate form
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a habit name')),
      );
      return;
    }

    if (_nameController.text.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Habit name must be at least 3 characters')),
      );
      return;
    }

    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }

    if (_isReminderEnabled && _reminderTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a reminder time')),
      );
      return;
    }

    try {
      // 1. Get Firebase user
      final firebaseUser = FirebaseAuth.instance.currentUser;
      if (firebaseUser == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User not authenticated')),
        );
        return;
      }

      // 2. Get Supabase client
      final supabase = Supabase.instance.client;

      // 3. Save habit to database with Firebase UID
      final response = await supabase
          .from('habits')
          .insert({
            'name': _nameController.text,
            'description': _descriptionController.text.isEmpty 
                ? null 
                : _descriptionController.text,
            'base_value': _impactValue.toDouble(),
            'is_positive': _isPositiveHabit,
            'is_default': false,
            'firebase_uid': firebaseUser.uid,  // Use Firebase UID directly
            'category': _mapCategoryToDb(_selectedCategory!),
          })
          .select()
          .single();
      
      final habitId = response['id'] as int;

      // 4. Save reminder if enabled
      if (_isReminderEnabled) {
        final timeStr = '${_reminderTime!.hour.toString().padLeft(2, '0')}:${_reminderTime!.minute.toString().padLeft(2, '0')}';
        
        await supabase
            .from('habit_reminders')
            .insert({
              'habit_id': habitId,
              'enabled': true,
              'reminder_time': timeStr,
              'daily': _isDaily,
              'monday': _isDaily ? false : _selectedDays[0],
              'tuesday': _isDaily ? false : _selectedDays[1],
              'wednesday': _isDaily ? false : _selectedDays[2],
              'thursday': _isDaily ? false : _selectedDays[3],
              'friday': _isDaily ? false : _selectedDays[4],
              'saturday': _isDaily ? false : _selectedDays[5],
              'sunday': _isDaily ? false : _selectedDays[6],
            });
      }

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('"${_nameController.text}" habit saved!'),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate back
      Navigator.pop(context);
    } on PostgrestException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Database error: ${e.message}'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving habit: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}