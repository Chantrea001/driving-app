import 'package:flutter/material.dart';

import 'package:driving_rule_app/models/driving_rule.dart';

class RuleDetailScreen extends StatelessWidget {
  const RuleDetailScreen({super.key, required this.rule});

  final DrivingRule rule;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(rule.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rule.title,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                rule.khmerTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.black54,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                rule.summary,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                rule.khmerSummary,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.black87,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                rule.description,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                rule.khmerDescription,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.black87,
                    ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Tip',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              const Text(
                'Practice these rules every day to become a safer driver and reduce the risk of accidents.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
