import 'package:flutter/material.dart';
import '../../../core/models/goal_model.dart';
import '../../../core/models/progress_model.dart';

class ProgressLoggerScreen extends StatefulWidget {
  final Goal goal;
  final Phase phase;

  const ProgressLoggerScreen({
    Key? key,
    required this.goal,
    required this.phase,
  }) : super(key: key);

  @override
  State<ProgressLoggerScreen> createState() => _ProgressLoggerScreenState();
}

class _ProgressLoggerScreenState extends State<ProgressLoggerScreen> {
  final TextEditingController _actionController = TextEditingController();
  final TextEditingController _outcomeController = TextEditingController();
  final TextEditingController _lessonController = TextEditingController();
  int _difficultyRating = 3;

  @override
  void dispose() {
    _actionController.dispose();
    _outcomeController.dispose();
    _lessonController.dispose();
    super.dispose();
  }

  void _submitProgress() {
    if (_actionController.text.isEmpty ||
        _outcomeController.text.isEmpty ||
        _lessonController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    // TODO: Save progress to Firebase
    print('Action: ${_actionController.text}');
    print('Outcome: ${_outcomeController.text}');
    print('Lesson: ${_lessonController.text}');
    print('Difficulty: $_difficultyRating');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Progress logged successfully!')),
    );

    // Clear fields
    _actionController.clear();
    _outcomeController.clear();
    _lessonController.clear();
    _difficultyRating = 3;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Progress'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1F4E79),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Phase Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F4FD),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.phase.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F4E79),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Goal: ${widget.goal.title}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Action Taken
            const Text(
              'What did you try?',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _actionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Describe the action you took today...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(height: 20),

            // Outcome
            const Text(
              'What was the outcome?',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _outcomeController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText:
                    'What happened? Did it work? What challenges did you face?',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(height: 20),

            // Lesson Learned
            const Text(
              'What did you learn?',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _lessonController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'What will you do differently next time?',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                contentPadding: const EdgeInsets.all(12),
              ),
            ),
            const SizedBox(height: 20),

            // Difficulty Rating
            const Text(
              'How difficult was this?',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Slider(
              value: _difficultyRating.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              label: _getDifficultyLabel(_difficultyRating),
              onChanged: (value) {
                setState(() {
                  _difficultyRating = value.toInt();
                });
              },
            ),
            const SizedBox(height: 8),
            Text(
              'Rating: ${_getDifficultyLabel(_difficultyRating)}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 32),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitProgress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1F4E79),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  'Log Progress',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDifficultyLabel(int rating) {
    switch (rating) {
      case 1:
        return 'Very Easy';
      case 2:
        return 'Easy';
      case 3:
        return 'Medium';
      case 4:
        return 'Hard';
      case 5:
        return 'Very Hard';
      default:
        return 'Medium';
    }
  }
}
