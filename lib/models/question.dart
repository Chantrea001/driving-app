class Question {
  final String id;
  final String module;
  final String question;
  final Map<int, String> options;
  final int answerIndex;

  const Question({
    required this.id,
    required this.module,
    required this.question,
    required this.options,
    required this.answerIndex,
  });

  bool get isImageQuestion => question.toLowerCase().endsWith('.png');
  String get answerText => options[answerIndex] ?? '';

  factory Question.fromJson(Map<String, dynamic> json, String module) {
    final builtOptions = <int, String>{};
    for (final key in ['0', '1', '2']) {
      if (json.containsKey(key)) {
        builtOptions[int.parse(key)] = json[key].toString();
      }
    }

    return Question(
      id: json['id'].toString(),
      module: module,
      question: json['question'].toString(),
      options: builtOptions,
      answerIndex: int.parse(json['answer'].toString()),
    );
  }
}
