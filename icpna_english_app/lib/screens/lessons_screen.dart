import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../services/database_service.dart';
import 'lesson_detail_screen.dart';

class LessonsScreen extends StatefulWidget {
  final VoidCallback onLessonCompleted;

  const LessonsScreen({super.key, required this.onLessonCompleted});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Level _selectedLevel = Level.a1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedLevel = Level.values[_tabController.index];
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _getLevelDescription(Level level) {
    switch (level) {
      case Level.a1:
        return 'Beginner - Start your English journey';
      case Level.a2:
        return 'Elementary - Build your foundation';
      case Level.b1:
        return 'Intermediate - Expand your skills';
      case Level.b2:
        return 'Upper Intermediate - Master English';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Theme.of(context).colorScheme.primary,
          child: TabBar(
            controller: _tabController,
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: const [
              Tab(text: 'A1'),
              Tab(text: 'A2'),
              Tab(text: 'B1'),
              Tab(text: 'B2'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _LevelLessonsView(
                level: Level.a1,
                onLessonCompleted: widget.onLessonCompleted,
              ),
              _LevelLessonsView(
                level: Level.a2,
                onLessonCompleted: widget.onLessonCompleted,
              ),
              _LevelLessonsView(
                level: Level.b1,
                onLessonCompleted: widget.onLessonCompleted,
              ),
              _LevelLessonsView(
                level: Level.b2,
                onLessonCompleted: widget.onLessonCompleted,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LevelLessonsView extends StatelessWidget {
  final Level level;
  final VoidCallback onLessonCompleted;

  const _LevelLessonsView({
    required this.level,
    required this.onLessonCompleted,
  });

  String _getLevelName(Level level) {
    switch (level) {
      case Level.a1:
        return 'A1 - Beginner';
      case Level.a2:
        return 'A2 - Elementary';
      case Level.b1:
        return 'B1 - Intermediate';
      case Level.b2:
        return 'B2 - Upper Intermediate';
    }
  }

  String _getLevelDescription(Level level) {
    switch (level) {
      case Level.a1:
        return 'Comienza tu viaje en el inglés con fundamentos básicos';
      case Level.a2:
        return 'Construye una base sólida del idioma';
      case Level.b1:
        return 'Expande tus habilidades comunicativas';
      case Level.b2:
        return 'Domina el inglés con confianza';
    }
  }

  @override
  Widget build(BuildContext context) {
    final lessons = DatabaseService.instance.getLessonsByLevel(level);
    final userProgress = DatabaseService.instance.getUserProgress();

    if (lessons.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.book_outlined,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No hay lecciones disponibles',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Pronto habrá más contenido',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Level Header
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.school,
                        color: Theme.of(context).colorScheme.primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getLevelName(level),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _getLevelDescription(level),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                LinearProgressIndicator(
                  value: _calculateLevelProgress(lessons, userProgress),
                  backgroundColor: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                const SizedBox(height: 8),
                Text(
                  '${(_calculateLevelProgress(lessons, userProgress) * 100).toInt()}% completado',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Lessons List
        ...lessons.map((lesson) {
          final lessonProgress = userProgress?.lessonsProgress[lesson.id];
          final isCompleted = lessonProgress?.isCompleted ?? false;
          final score = lessonProgress?.score ?? 0;

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _LessonCard(
              lesson: lesson,
              isCompleted: isCompleted,
              score: score,
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LessonDetailScreen(lesson: lesson),
                  ),
                );
                onLessonCompleted();
              },
            ),
          );
        }),
      ],
    );
  }

  double _calculateLevelProgress(List<Lesson> lessons, userProgress) {
    if (lessons.isEmpty) return 0;
    if (userProgress == null) return 0;

    int completed = 0;
    for (var lesson in lessons) {
      final progress = userProgress.lessonsProgress[lesson.id];
      if (progress?.isCompleted ?? false) {
        completed++;
      }
    }

    return completed / lessons.length;
  }
}

class _LessonCard extends StatelessWidget {
  final Lesson lesson;
  final bool isCompleted;
  final int score;
  final VoidCallback onTap;

  const _LessonCard({
    required this.lesson,
    required this.isCompleted,
    required this.score,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? Colors.green.withOpacity(0.1)
                          : Theme.of(context).colorScheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isCompleted ? Icons.check_circle : Icons.play_circle_outline,
                      color: isCompleted
                          ? Colors.green
                          : Theme.of(context).colorScheme.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Unidad ${lesson.unit}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          lesson.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                  if (isCompleted)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$score pts',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                lesson.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${lesson.estimatedMinutes} min',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.quiz, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${lesson.exercises.length} ejercicios',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
