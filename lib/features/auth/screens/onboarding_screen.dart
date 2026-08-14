
Import ‘package:flutter/material.dart’;

Class OnboardingScreen extends StatefulWidget {
  Const OnboardingScreen({Key? Key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

Class _OnboardingScreenState extends State<OnboardingScreen> {
  Final TextEditingController _goalController = TextEditingController();
  String _selectedLevel = ‘Beginner’;
  String _selectedCategory = ‘Business’;

  Final List<String> levels = [‘Beginner’, ‘Intermediate’, ‘Advanced’];
  Final List<String> categories = [‘Business’, ‘Education’, ‘Health’, ‘Finance’, ‘Creative’];

  @override
  Void dispose() {
    _goalController.dispose();
    Super.dispose();
  }

  Void _submitGoal() {
    If (_goalController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        Const SnackBar(content: Text(‘Please enter a goal’)),
      );
      Return;
    }
    // TODO: Send goal to AI and generate phases
    Print(‘Goal: ${_goalController.text}’);
    Print(‘Level: $_selectedLevel’);
    Print(‘Category: $_selectedCategory’);
  }

  @override
  Widget build(BuildContext context) {
    Return Scaffold(
      appBar: AppBar(
        title: const Text(‘Define Your Goal’),
        centerTitle: true,
        backgroundColor: const Color(0xFF1F4E79),
      ),
      Body: SingleChildScrollView(
        Padding: const EdgeInsets.all(20),
        Child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              ‘What do you want to achieve?’,
              Style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Const SizedBox(height: 16),
            TextField(
              Controller: _goalController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: ‘e.g., Start a poultry farming business’,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
            Const SizedBox(height: 24),
            Const Text(
              ‘Your Experience Level’,
              Style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Const SizedBox(height: 12),
            DropdownButton<String>(
              Value: _selectedLevel,
              isExpanded: true,
              items: levels.map((String level) {
                return DropdownMenuItem<String>(
                  value: level,
                  child: Text(level),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedLevel = newValue!;
                });
              },
            ),
            Const SizedBox(height: 24),
            Const Text(
              ‘Category’,
              Style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Const SizedBox(height: 12),
            DropdownButton<String>(
              Value: _selectedCategory,
              isExpanded: true,
              items: categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCategory = newValue!;
                });
              },
            ),
            Const SizedBox(height: 32),
            SizedBox(
              Width: double.infinity,
              Child: ElevatedButton(
                onPressed: _submitGoal,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1F4E79),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                Child: const Text(
                  ‘Generate My Plan’,
                  Style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
