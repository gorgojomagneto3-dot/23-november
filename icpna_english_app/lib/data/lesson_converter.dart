// Helper function to convert old format lessons to new format
// This file is temporary and helps migrate ICPNA content to the correct structure

import '../models/lesson.dart';

// Convert simple VocabularyItem (old) to new VocabularyItem
VocabularyItem convertVocab({
  required String word,
  required String translation,
  required String pronunciation,
  required String exampleSentence,
  String? imageUrl,
}) {
  return VocabularyItem(
    word: word,
    translation: translation,
    pronunciation: pronunciation,
    partOfSpeech: '', // Will be inferred or left empty
    examples: [exampleSentence],
    audioPath: null,
    imagePath: imageUrl?.isEmpty == true ? null : imageUrl,
  );
}

// Convert simple GrammarPoint (old) to new GrammarPoint
GrammarPoint convertGrammar({
  required String title,
  required String explanation,
  required List<String> examples,
}) {
  // Extract rules from explanation (split by newlines)
  final rules = explanation.split('\n').where((line) => line.trim().isNotEmpty).toList();
  
  return GrammarPoint(
    title: title,
    explanation: explanation,
    examples: examples,
    rules: rules.isEmpty ? ['See explanation above'] : rules,
    tip: null,
  );
}
