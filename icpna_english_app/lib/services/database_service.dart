import 'package:hive_flutter/hive_flutter.dart';
import '../models/lesson.dart';
import '../models/user_progress.dart';
import 'icpna_content_service.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();
  DatabaseService._internal();

  static const String lessonsBoxName = 'lessons';
  static const String progressBoxName = 'progress';
  static const String settingsBoxName = 'settings';

  late Box<Lesson> lessonsBox;
  late Box<UserProgress> progressBox;
  late Box settingsBox;

  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;

    // Open boxes
    lessonsBox = await Hive.openBox<Lesson>(lessonsBoxName);
    progressBox = await Hive.openBox<UserProgress>(progressBoxName);
    settingsBox = await Hive.openBox(settingsBoxName);

    // Populate with initial content if empty
    if (lessonsBox.isEmpty) {
      await _populateInitialContent();
    }

    // Initialize user progress if not exists
    if (progressBox.isEmpty) {
      await _initializeUserProgress();
    }

    _isInitialized = true;
  }

  Future<void> _populateInitialContent() async {
    final lessons = ICPNAContentService.getAllLessons();
    for (var lesson in lessons) {
      await lessonsBox.put(lesson.id, lesson);
    }
  }

  Future<void> _initializeUserProgress() async {
    final progress = UserProgress(
      userId: 'default_user',
      currentLevel: Level.a1,
      currentUnit: 1,
    );
    await progressBox.put('default_user', progress);
  }

  // Lesson Operations
  List<Lesson> getLessonsByLevel(Level level) {
    return lessonsBox.values.where((lesson) => lesson.level == level).toList()
      ..sort((a, b) => a.unit.compareTo(b.unit));
  }

  Lesson? getLessonById(String id) {
    return lessonsBox.get(id);
  }

  Future<void> updateLesson(Lesson lesson) async {
    await lessonsBox.put(lesson.id, lesson);
  }

  // Progress Operations
  UserProgress? getUserProgress() {
    return progressBox.get('default_user');
  }

  Future<void> updateUserProgress(UserProgress progress) async {
    await progressBox.put('default_user', progress);
  }

  Future<void> updateLessonProgress(String lessonId, LessonProgress lessonProgress) async {
    final userProgress = getUserProgress();
    if (userProgress != null) {
      final updatedProgress = Map<String, LessonProgress>.from(userProgress.lessonsProgress);
      updatedProgress[lessonId] = lessonProgress;
      
      await updateUserProgress(userProgress.copyWith(
        lessonsProgress: updatedProgress,
      ));
    }
  }

  Future<void> updateStreak() async {
    final userProgress = getUserProgress();
    if (userProgress != null) {
      final now = DateTime.now();
      final lastStudy = userProgress.lastStudyDate;
      
      int newStreak = userProgress.streak;
      if (_isSameDay(now, lastStudy)) {
        // Same day, no change
        return;
      } else if (_isConsecutiveDay(now, lastStudy)) {
        // Consecutive day, increase streak
        newStreak++;
      } else {
        // Streak broken, reset to 1
        newStreak = 1;
      }

      await updateUserProgress(userProgress.copyWith(
        streak: newStreak,
        lastStudyDate: now,
      ));
    }
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  bool _isConsecutiveDay(DateTime current, DateTime previous) {
    final difference = current.difference(previous).inDays;
    return difference == 1;
  }

  // Settings Operations
  Future<void> saveSetting(String key, dynamic value) async {
    await settingsBox.put(key, value);
  }

  dynamic getSetting(String key, {dynamic defaultValue}) {
    return settingsBox.get(key, defaultValue: defaultValue);
  }

  // Statistics
  Map<String, dynamic> getStatistics() {
    final progress = getUserProgress();
    if (progress == null) {
      return {};
    }

    final completedLessons = progress.lessonsProgress.values
        .where((lp) => lp.isCompleted)
        .length;

    final totalLessons = lessonsBox.length;
    final completionRate = totalLessons > 0
        ? (completedLessons / totalLessons * 100).toInt()
        : 0;

    return {
      'completedLessons': completedLessons,
      'totalLessons': totalLessons,
      'completionRate': completionRate,
      'streak': progress.streak,
      'totalScore': progress.totalScore,
      'totalMinutes': progress.totalMinutesStudied,
      'skillScores': progress.skillScores,
    };
  }
}
