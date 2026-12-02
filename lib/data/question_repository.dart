import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';

import '../models/question.dart';

class QuestionRepository {
  static const _modules = [
    'general',
    'sign',
    'priority',
    'technique',
    'emergency',
  ];

  static Future<List<Question>> loadModule(String module) async {
    final data = await rootBundle.loadString('assets/data/$module.json');
    final jsonList = json.decode(data) as List<dynamic>;
    return jsonList
        .map((item) => Question.fromJson(item as Map<String, dynamic>, module))
        .toList();
  }

  static Future<Map<String, List<Question>>> loadAllModules() async {
    final Map<String, List<Question>> result = {};
    for (final module in _modules) {
      result[module] = await loadModule(module);
    }
    return result;
  }

  static List<Question> buildExamQuestions(Map<String, List<Question>> allQuestions) {
    final random = Random();
    final general = List<Question>.from(allQuestions['general'] ?? [])..shuffle(random);
    final sign = List<Question>.from(allQuestions['sign'] ?? [])..shuffle(random);
    final priority = List<Question>.from(allQuestions['priority'] ?? [])..shuffle(random);
    final technique = List<Question>.from(allQuestions['technique'] ?? [])..shuffle(random);
    final emergency = List<Question>.from(allQuestions['emergency'] ?? [])..shuffle(random);

    final firstGeneral = general.take(min(15, general.length)).toList();
    final remainingGeneral = general.skip(firstGeneral.length).toList();
    final secondGeneral = remainingGeneral.take(min(5, remainingGeneral.length)).toList();

    final signQuestions = sign.take(min(10, sign.length)).toList();
    final priorityQuestions = priority.take(min(5, priority.length)).toList();
    final techniqueQuestions = technique.take(min(5, technique.length)).toList();
    final emergencyQuestions = emergency.take(min(5, emergency.length)).toList();

    final questions = <Question>[];
    questions.addAll(firstGeneral);
    questions.addAll(signQuestions);
    questions.addAll(priorityQuestions);
    questions.addAll(secondGeneral);
    questions.addAll(techniqueQuestions);
    questions.addAll(emergencyQuestions);
    return questions;
  }

  static List<Question> filterQuestions(List<Question> questions, String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return questions;

    return questions.where((question) {
      final questionText = question.question.toLowerCase();
      final optionsText = question.options.values.join(' ').toLowerCase();
      return questionText.contains(normalized) || optionsText.contains(normalized);
    }).toList();
  }
}
