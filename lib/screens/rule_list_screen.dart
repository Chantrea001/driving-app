import 'package:flutter/material.dart';

import 'package:driving_rule_app/driving_rule_data.dart';
import 'rule_detail_screen.dart';

class RuleListScreen extends StatelessWidget {
  const RuleListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Driving Rules'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kDrivingRules.length,
        itemBuilder: (context, index) {
          final rule = kDrivingRules[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(rule.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(rule.summary),
                  const SizedBox(height: 4),
                  Text(
                    rule.khmerSummary,
                    style: const TextStyle(color: Colors.black54),
                  ),
                ],
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RuleDetailScreen(rule: rule),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
