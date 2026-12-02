import 'dart:async';

import 'package:flutter/material.dart';

import 'package:driving_rule_app/data/question_repository.dart';
import 'package:driving_rule_app/models/question.dart';
import 'package:driving_rule_app/screens/result_screen.dart';

class ExamScreen extends StatefulWidget {
  const ExamScreen({super.key});

  @override
  State<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends State<ExamScreen> {
  static const _duration = Duration(minutes: 45);
  final List<int?> _selectedAnswers = [];
  List<Question> _questions = [];
  int _currentQuestionIndex = 0;
  bool _loading = true;
  bool _failedDuePriority = false;
  bool _timedOut = false;
  Timer? _timer;
  Duration _remaining = _duration;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadExamQuestions();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadExamQuestions() async {
    try {
      final modules = await QuestionRepository.loadAllModules();
      final examQuestions = QuestionRepository.buildExamQuestions(modules);
      setState(() {
        _questions = examQuestions;
        _selectedAnswers.addAll(List<int?>.filled(examQuestions.length, null));
        _loading = false;
      });
      _startTimer();
    } catch (error) {
      setState(() {
        _errorMessage = 'Unable to load exam questions.';
        _loading = false;
      });
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_remaining.inSeconds <= 1) {
          _remaining = Duration.zero;
          _timedOut = true;
          timer.cancel();
          _finishExam();
          return;
        }
        _remaining = _remaining - const Duration(seconds: 1);
      });
    });
  }

  void _selectAnswer(int questionIndex, int optionIndex) {
    setState(() {
      _selectedAnswers[questionIndex] = optionIndex;
    });
  }

  Question get _currentQuestion => _questions[_currentQuestionIndex];

  bool get _isLastQuestion => _currentQuestionIndex == _questions.length - 1;

  bool get _allAnswered => !_selectedAnswers.contains(null);

  void _showAnswerRequiredSnackbar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Please select an answer before moving on.')),
    );
  }

  void _goToPreviousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex -= 1;
      });
    }
  }

  void _goToNextQuestion() {
    final selected = _selectedAnswers[_currentQuestionIndex];
    if (selected == null) {
      _showAnswerRequiredSnackbar();
      return;
    }

    final question = _currentQuestion;
    if (question.module == 'priority' && selected != question.answerIndex) {
      _failedDuePriority = true;
      _finishExam();
      return;
    }

    if (_isLastQuestion) {
      _submitExam();
      return;
    }

    setState(() {
      _currentQuestionIndex += 1;
    });
  }

  void _submitExam() {
    if (!_allAnswered) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please answer all questions before submitting.')),
      );
      return;
    }

    _failedDuePriority = false;
    for (var i = 0; i < _questions.length; i++) {
      final question = _questions[i];
      final selected = _selectedAnswers[i];
      if (question.module == 'priority' && selected != question.answerIndex) {
        _failedDuePriority = true;
        break;
      }
    }

    _finishExam();
  }

  void _finishExam() {
    _timer?.cancel();
    final score = _calculateScore();
    final passed = !_failedDuePriority && score >= 38;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          score: score,
          totalQuestions: _questions.length,
          passed: passed,
          failedDuePriority: _failedDuePriority,
          timedOut: _timedOut,
          questions: _questions,
          selectedAnswers: _selectedAnswers,
        ),
      ),
    );
  }

  int _calculateScore() {
    var score = 0;
    for (var i = 0; i < _questions.length; i++) {
      final selected = _selectedAnswers[i];
      if (selected != null && selected == _questions[i].answerIndex) {
        score += 1;
      }
    }
    return score;
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Exam / ប្រឡង'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                _formatDuration(_remaining),
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF176), Color(0xFF64B5F6), Color(0xFFEF5350)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _errorMessage != null
                    ? Center(child: Text(_errorMessage!))
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildHeader(context),
                          const SizedBox(height: 12),
                          Expanded(child: _buildCurrentQuestion()),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: _currentQuestionIndex > 0 ? _goToPreviousQuestion : null,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    side: const BorderSide(color: Colors.white54),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text('Previous / ត្រលប់'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: _goToNextQuestion,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2F80ED),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    _isLastQuestion ? 'Finish / បញ្ចប់' : 'Next / បន្ទាប់',
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final total = _questions.length;
    final answered = _selectedAnswers.where((answer) => answer != null).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Exam Questions $total\nសំណួរ $total',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1F4BB0),
              ),
        ),
        const SizedBox(height: 6),
        Text(
          'Answered $answered of $total\nបានឆ្លើយ $answered ពី $total',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _StatusBadge(label: 'Remaining\nសល់', value: _formatDuration(_remaining)),
            const SizedBox(width: 10),
            _StatusBadge(label: 'Required\nត្រូវការ', value: '38+ correct'),
          ],
        ),
      ],
    );
  }

  Widget _buildCurrentQuestion() {
    if (_questions.isEmpty) {
      return const Center(child: Text('No questions available'));
    }

    final question = _currentQuestion;
    final selected = _selectedAnswers[_currentQuestionIndex];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildQuestionCard(question, selected, _currentQuestionIndex),
          const SizedBox(height: 16),
          Text(
            'Question ${_currentQuestionIndex + 1} of ${_questions.length}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(Question question, int? selected, int questionIndex) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Question ${questionIndex + 1}',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1F4BB0),
                ),
          ),
          const SizedBox(height: 10),
          Text(
            question.module.toUpperCase(),
            style: TextStyle(
              color: Colors.blue.shade600,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14),
          if (question.isImageQuestion)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 120,
                width: double.infinity,
                child: Image.asset(
                  'assets/sign/${question.question}',
                  fit: BoxFit.contain,
                ),
              ),
            )
          else
            Text(
              question.question,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
          const SizedBox(height: 18),
          Column(
            children: question.options.entries.map((entry) {
              final label = ['ក', 'ខ', 'គ'][entry.key];
              return _OptionCard(
                label: label,
                text: entry.value,
                selected: selected == entry.key,
                onTap: () => _selectAnswer(questionIndex, entry.key),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.blue.shade50),
            ),
            child: const Text(
              'Note: A wrong Priority question ends the exam immediately. Other wrong answers are scored normally.',
              style: TextStyle(color: Colors.black87, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final String value;

  const _StatusBadge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final String label;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _OptionCard({
    required this.label,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF2F80ED) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? const Color(0xFF2F80ED) : Colors.blue.shade50,
            width: selected ? 1.8 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: selected ? Colors.white : Colors.blue.shade50,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  label,
                  style: TextStyle(
                    color: selected ? const Color(0xFF2F80ED) : Colors.blue.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black87,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
