import 'dart:convert';

import '../../../core/database/app_database.dart';

/// Normalizes short-answer text for forgiving equality checks:
/// lowercases, strips punctuation, trims, and collapses whitespace.
String normalizeShortAnswer(String raw) {
  return raw
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9\s]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

List<String> parseStringListJson(String? jsonStr) {
  if (jsonStr == null || jsonStr.isEmpty) return const [];
  try {
    final decoded = jsonDecode(jsonStr);
    if (decoded is List) {
      return decoded.map((e) => e.toString()).toList();
    }
  } catch (_) {}
  return const [];
}

bool gradeQuestion(
  LocalQuizQuestion question, {
  int? selectedOptionIndex,
  String? answerText,
  bool manualOverrideCorrect = false,
}) {
  if (question.questionType == 'short_answer') {
    if (manualOverrideCorrect) return true;
    final normalizedInput = normalizeShortAnswer(answerText ?? '');
    if (normalizedInput.isEmpty) return false;
    final accepted = parseStringListJson(question.acceptedAnswersJson);
    return accepted.any((a) => normalizeShortAnswer(a) == normalizedInput);
  }

  return selectedOptionIndex != null &&
      selectedOptionIndex == question.correctOptionIndex;
}
