import 'package:flutter/material.dart';

import '../models/question.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final bool passed;
  final bool failedDuePriority;
  final bool timedOut;
  final List<Question> questions;
  final List<int?> selectedAnswers;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.passed,
    required this.failedDuePriority,
    required this.timedOut,
    required this.questions,
    required this.selectedAnswers,
  });

  @override
  Widget build(BuildContext context) {
    final title = passed ? 'Passed / ជាប់' : 'Failed / មិនជាប់';
    final subtitle = failedDuePriority
        ? 'You answered a Priority question incorrectly and the exam ended. / សំណួរ Priority ឆ្លើយខុស បញ្ចប់ការប្រឡង។'
        : timedOut
            ? 'Time is up. The exam is over. / ពេលវេលាបានបញ្ចប់។'
            : passed
                ? 'Great job! You met the passing score. / អបអរសាទរ! អ្នកបានជាប់ប្រឡង។'
                : 'You did not reach the passing score. / អ្នកមិនទាន់ទទួលបានពិន្ទុជាប់។';

    final bgColor = failedDuePriority || !passed
        ? Colors.red.shade50
        : Colors.yellow.shade50;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('Result')),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: failedDuePriority || !passed
                ? [Colors.red.shade200, Colors.red.shade50]
                : [Colors.yellow.shade700, Colors.yellow.shade200],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: passed
                            ? Colors.green.shade100
                            : Colors.red.shade100,
                        child: Icon(
                          passed ? Icons.emoji_events : Icons.cancel_outlined,
                          size: 56,
                          color: passed
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(title,
                          style: const TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(subtitle, textAlign: TextAlign.center),
                      const SizedBox(height: 18),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 10,
                                offset: const Offset(0, 6)),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.score, color: Colors.orange.shade700),
                            const SizedBox(width: 12),
                            Text('$score',
                                style: const TextStyle(
                                    fontSize: 34, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            Text('/ $totalQuestions',
                                style: const TextStyle(
                                  fontSize: 16,
                                )),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.popUntil(
                                    context, (route) => route.isFirst);
                              },
                              child:
                                  const Text('Back to Home / ត្រឡប់ទៅទំព័រមុខ'),
                              style: ElevatedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(48)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.popUntil(
                                    context, (route) => route.isFirst);
                                Navigator.pushNamed(context, '/exam');
                              },
                              child: const Text('Retry / សាកល្បងម្ដងទៀត'),
                              style: OutlinedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(48)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                const Text('Details / សេចក្តីលម្អិត',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView.builder(
                    itemCount: questions.length,
                    itemBuilder: (context, index) {
                      final q = questions[index];
                      final sel = selectedAnswers.length > index
                          ? selectedAnswers[index]
                          : null;
                      final correct = q.answerIndex;
                      final isCorrect = sel != null && sel == correct;
                      String selText;
                      if (sel == null) {
                        selText = 'No answer / គ្មានចម្លើយ';
                      } else {
                        final label = ['ក', 'ខ', 'គ', 'ឃ'][sel];
                        selText = '$label - ${q.options[sel]}';
                      }
                      final correctLabel = ['ក', 'ខ', 'គ', 'ឃ'][correct];
                      final correctText =
                          '$correctLabel - ${q.options[correct]}';

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Text(
                                      'Q${index + 1} • ${q.module.toUpperCase()}',
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700)),
                                  const Spacer(),
                                  Icon(
                                      isCorrect
                                          ? Icons.check_circle
                                          : Icons.close,
                                      color: isCorrect
                                          ? Colors.green
                                          : Colors.red),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (q.isImageQuestion)
                                Image.asset('assets/sign/${q.question}')
                              else
                                Text(q.question),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: isCorrect
                                      ? Colors.green.shade50
                                      : Colors.red.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: isCorrect
                                          ? Colors.green
                                          : Colors.red),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        'Your answer / ចម្លើយរបស់អ្នក: $selText',
                                        style: TextStyle(
                                            color: isCorrect
                                                ? Colors.green.shade800
                                                : Colors.red.shade800)),
                                    const SizedBox(height: 6),
                                    Text(
                                        'Correct answer / ចម្លើយត្រឹមត្រូវ: $correctText',
                                        style: const TextStyle(
                                            color: Colors.black87)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
