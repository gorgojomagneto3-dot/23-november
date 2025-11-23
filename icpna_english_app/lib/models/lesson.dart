import 'package:hive/hive.dart';

part 'lesson.g.dart';

@HiveType(typeId: 0)
class Lesson {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final Level level;

  @HiveField(4)
  final int unit;

  @HiveField(5)
  final List<String> objectives;

  @HiveField(6)
  final List<VocabularyItem> vocabulary;

  @HiveField(7)
  final List<GrammarPoint> grammar;

  @HiveField(8)
  final List<Exercise> exercises;

  @HiveField(9)
  final bool isCompleted;

  @HiveField(10)
  final int estimatedMinutes;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.unit,
    required this.objectives,
    required this.vocabulary,
    required this.grammar,
    required this.exercises,
    this.isCompleted = false,
    this.estimatedMinutes = 30,
  });

  Lesson copyWith({
    String? id,
    String? title,
    String? description,
    Level? level,
    int? unit,
    List<String>? objectives,
    List<VocabularyItem>? vocabulary,
    List<GrammarPoint>? grammar,
    List<Exercise>? exercises,
    bool? isCompleted,
    int? estimatedMinutes,
  }) {
    return Lesson(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      level: level ?? this.level,
      unit: unit ?? this.unit,
      objectives: objectives ?? this.objectives,
      vocabulary: vocabulary ?? this.vocabulary,
      grammar: grammar ?? this.grammar,
      exercises: exercises ?? this.exercises,
      isCompleted: isCompleted ?? this.isCompleted,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    );
  }
}

@HiveType(typeId: 1)
enum Level {
  @HiveField(0)
  a1,
  @HiveField(1)
  a2,
  @HiveField(2)
  b1,
  @HiveField(3)
  b2,
}

@HiveType(typeId: 2)
class VocabularyItem {
  @HiveField(0)
  final String word;

  @HiveField(1)
  final String translation;

  @HiveField(2)
  final String pronunciation;

  @HiveField(3)
  final String partOfSpeech;

  @HiveField(4)
  final List<String> examples;

  @HiveField(5)
  final String? audioPath;

  @HiveField(6)
  final String? imagePath;

  VocabularyItem({
    required this.word,
    required this.translation,
    required this.pronunciation,
    required this.partOfSpeech,
    required this.examples,
    this.audioPath,
    this.imagePath,
  });
}

@HiveType(typeId: 3)
class GrammarPoint {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String explanation;

  @HiveField(2)
  final List<String> examples;

  @HiveField(3)
  final List<String> rules;

  @HiveField(4)
  final String? tip;

  GrammarPoint({
    required this.title,
    required this.explanation,
    required this.examples,
    required this.rules,
    this.tip,
  });
}

@HiveType(typeId: 4)
class Exercise {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final ExerciseType type;

  @HiveField(2)
  final String question;

  @HiveField(3)
  final List<String> options;

  @HiveField(4)
  final dynamic correctAnswer;

  @HiveField(5)
  final String? explanation;

  @HiveField(6)
  final String? audioPath;

  @HiveField(7)
  final Skill skill;

  Exercise({
    required this.id,
    required this.type,
    required this.question,
    required this.options,
    required this.correctAnswer,
    this.explanation,
    this.audioPath,
    this.skill = Skill.grammar,
  });
}

@HiveType(typeId: 5)
enum ExerciseType {
  @HiveField(0)
  multipleChoice,
  @HiveField(1)
  fillInTheBlank,
  @HiveField(2)
  trueFalse,
  @HiveField(3)
  matching,
  @HiveField(4)
  ordering,
  @HiveField(5)
  listening,
  @HiveField(6)
  speaking,
  @HiveField(7)
  writing,
}

@HiveType(typeId: 6)
enum Skill {
  @HiveField(0)
  grammar,
  @HiveField(1)
  vocabulary,
  @HiveField(2)
  reading,
  @HiveField(3)
  listening,
  @HiveField(4)
  speaking,
  @HiveField(5)
  writing,
}
