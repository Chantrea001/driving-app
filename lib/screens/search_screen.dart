import 'package:flutter/material.dart';

import 'package:driving_rule_app/data/question_repository.dart';
import 'package:driving_rule_app/models/question.dart';

class SearchScreen extends StatefulWidget {
  final String moduleKey;
  final String title;

  const SearchScreen({super.key, required this.moduleKey, required this.title});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final Future<List<Question>> _questionsFuture;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _questionsFuture = QuestionRepository.loadModule(widget.moduleKey);
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search questions or answers / ស្វែងរកសំណួរ ឬ ចម្លើយ',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<Question>>(
                future: _questionsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(child: Text('Failed to load questions. / មិនអាចផ្ទុកសំណួរបាន'));
                  }

                  final questions = QuestionRepository.filterQuestions(snapshot.data ?? [], _query);

                  if (questions.isEmpty) {
                    return const Center(child: Text('No questions found. / មិនមានសំណួរបានរកឃើញ'));
                  }

                  return ListView.separated(
                    itemCount: questions.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final question = questions[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (question.isImageQuestion)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Image.asset(
                                    'assets/sign/${question.question}',
                                    fit: BoxFit.contain,
                                  ),
                                )
                              else
                                Text(
                                  question.question,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                              const SizedBox(height: 12),
                              ...question.options.entries.map((entry) {
                                final label = ['ក', 'ខ', 'គ'][entry.key];
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Text('$label- ${entry.value}'),
                                );
                              }),
                              const Divider(height: 24),
                              Text(
                                  'Answer / ចម្លើយ: ${question.answerText}',
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
