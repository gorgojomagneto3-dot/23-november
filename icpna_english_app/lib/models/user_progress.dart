import 'package:hive/hive.dart';
import 'lesson.dart' show Level, Skill;

part 'user_progress.g.dart';

@HiveType(typeId: 7)
class UserProgress {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final Level currentLevel;

  @HiveField(2)
  final int currentUnit;

  @HiveField(3)
  final Map<String, LessonProgress> lessonsProgress;

  @HiveField(4)
  final int totalScore;

  @HiveField(5)
  final int streak;

  @HiveField(6)
  final DateTime lastStudyDate;

  @HiveField(7)
  final int totalMinutesStudied;

  @HiveField(8)
  final Map<Skill, int> skillScores;

  @HiveField(9)
  final List<Achievement> achievements;

  UserProgress({
    required this.userId,
    this.currentLevel = Level.a1,
    this.currentUnit = 1,
    Map<String, LessonProgress>? lessonsProgress,
    this.totalScore = 0,
    this.streak = 0,
    DateTime? lastStudyDate,
    this.totalMinutesStudied = 0,
    Map<Skill, int>? skillScores,
    List<Achievement>? achievements,
  })  : lessonsProgress = lessonsProgress ?? {},
        lastStudyDate = lastStudyDate ?? DateTime.now(),
        skillScores = skillScores ??
            {
              Skill.grammar: 0,
              Skill.vocabulary: 0,
              Skill.reading: 0,
              Skill.listening: 0,
              Skill.speaking: 0,
              Skill.writing: 0,
            },
        achievements = achievements ?? [];

  UserProgress copyWith({
    String? userId,
    Level? currentLevel,
    int? currentUnit,
    Map<String, LessonProgress>? lessonsProgress,
    int? totalScore,
    int? streak,
    DateTime? lastStudyDate,
    int? totalMinutesStudied,
    Map<Skill, int>? skillScores,
    List<Achievement>? achievements,
  }) {
    return UserProgress(
      userId: userId ?? this.userId,
      currentLevel: currentLevel ?? this.currentLevel,
      currentUnit: currentUnit ?? this.currentUnit,
      lessonsProgress: lessonsProgress ?? this.lessonsProgress,
      totalScore: totalScore ?? this.totalScore,
      streak: streak ?? this.streak,
      lastStudyDate: lastStudyDate ?? this.lastStudyDate,
      totalMinutesStudied: totalMinutesStudied ?? this.totalMinutesStudied,
      skillScores: skillScores ?? this.skillScores,
      achievements: achievements ?? this.achievements,
    );
  }
}

@HiveType(typeId: 8)
class LessonProgress {
  @HiveField(0)
  final String lessonId;

  @HiveField(1)
  final bool isCompleted;

  @HiveField(2)
  final int score;

  @HiveField(3)
  final int attempts;

  @HiveField(4)
  final DateTime? completedDate;

  @HiveField(5)
  final Map<String, bool> exercisesCompleted;

  LessonProgress({
    required this.lessonId,
    this.isCompleted = false,
    this.score = 0,
    this.attempts = 0,
    this.completedDate,
    Map<String, bool>? exercisesCompleted,
  }) : exercisesCompleted = exercisesCompleted ?? {};
}

@HiveType(typeId: 9)
class Achievement {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String icon;

  @HiveField(4)
  final DateTime earnedDate;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.earnedDate,
  });
}
