import 'package:flutter/material.dart';
import 'package:tae_app/core/models/goal_model.dart';
import 'progress_logger_screen.dart';

class GoalDisplayScreen extends StatefulWidget {
  final Goal goal;

  const GoalDisplayScreen({super.key, required this.goal});

  @override
  State<GoalDisplayScreen> createState() => _GoalDisplayScreenState();
}

class _GoalDisplayScreenState extends State<GoalDisplayScreen> {
  int currentPhaseIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Plan'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1F4E79),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Goal Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F4FD),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFF2E75B6), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.goal.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F4E79),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Chip(
                          label: Text(widget.goal.category),
                          backgroundColor: const Color(0xFF2E75B6),
                          labelStyle: const TextStyle(color: Colors.white),
                        ),
                        const SizedBox(width: 8),
                        Chip(
                          label: Text(widget.goal.level),
                          backgroundColor: const Color(0xFF2E75B6),
                          labelStyle: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Phases List
              const Text(
                'Your Phases',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.goal.phases.length,
                itemBuilder: (context, index) {
                  final phase = widget.goal.phases[index];
                  final isCurrentPhase = index == currentPhaseIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        currentPhaseIndex = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isCurrentPhase ? const Color(0xFFE8F4FD) : Colors.white,
                        border: Border.all(
                          color: isCurrentPhase ? const Color(0xFF2E75B6) : Colors.grey[300]!,
                          width: isCurrentPhase ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Phase ${phase.phaseNumber}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1F4E79),
                                ),
                              ),
                              if (phase.completed)
                                const Icon(Icons.check_circle, color: Colors.green),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            phase.title,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${phase.estimatedDays} days',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Current Phase Details
              if (widget.goal.phases.isNotEmpty)
                buildPhaseDetails(widget.goal.phases[currentPhaseIndex]),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPhaseDetails(Phase phase) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Phase Details',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(
          phase.description,
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 16),
        const Text(
          'Milestones',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...phase.milestones.map((milestone) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                const Icon(Icons.check_box_outline_blank, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(milestone, style: const TextStyle(fontSize: 13)),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProgressLoggerScreen(
                  goal: widget.goal,
                  phase: phase,
                )),
              );
              // TODO: Navigate to Progress Logger
            },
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
    );
  }
}

