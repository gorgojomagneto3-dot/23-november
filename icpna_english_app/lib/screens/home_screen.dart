import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../models/user_progress.dart';
import '../models/lesson.dart';
import 'lessons_screen.dart';
import 'vocabulary_screen.dart';
import 'progress_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const HomeScreen({super.key, required this.onThemeToggle});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  UserProgress? _userProgress;
  Map<String, dynamic> _statistics = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final progress = DatabaseService.instance.getUserProgress();
    final stats = DatabaseService.instance.getStatistics();
    setState(() {
      _userProgress = progress;
      _statistics = stats;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _HomeTab(
        userProgress: _userProgress,
        statistics: _statistics,
        onRefresh: _loadData,
      ),
      LessonsScreen(onLessonCompleted: _loadData),
      const VocabularyScreen(),
      const ProgressScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ICPNA English'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsScreen(
                    onThemeToggle: widget.onThemeToggle,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: 'Lecciones',
          ),
          NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            selectedIcon: Icon(Icons.library_books),
            label: 'Vocabulario',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Progreso',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  final UserProgress? userProgress;
  final Map<String, dynamic> statistics;
  final VoidCallback onRefresh;

  const _HomeTab({
    required this.userProgress,
    required this.statistics,
    required this.onRefresh,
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

  @override
  Widget build(BuildContext context) {
    if (userProgress == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: () async {
        onRefresh();
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '¡Bienvenido de vuelta! 👋',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Nivel actual: ${_getLevelName(userProgress!.currentLevel)}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Unidad ${userProgress!.currentUnit}',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Statistics Grid
            Text(
              'Tus Estadísticas',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                _StatCard(
                  icon: Icons.local_fire_department,
                  title: 'Racha',
                  value: '${userProgress!.streak}',
                  subtitle: 'días',
                  color: Colors.orange,
                ),
                _StatCard(
                  icon: Icons.emoji_events,
                  title: 'Puntos',
                  value: '${statistics['totalScore'] ?? 0}',
                  subtitle: 'pts',
                  color: Colors.amber,
                ),
                _StatCard(
                  icon: Icons.check_circle,
                  title: 'Completado',
                  value: '${statistics['completionRate'] ?? 0}%',
                  subtitle: 'del curso',
                  color: Colors.green,
                ),
                _StatCard(
                  icon: Icons.access_time,
                  title: 'Tiempo',
                  value: '${userProgress!.totalMinutesStudied}',
                  subtitle: 'minutos',
                  color: Colors.blue,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Quick Actions
            Text(
              'Acciones Rápidas',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            _QuickActionButton(
              icon: Icons.play_circle_outline,
              title: 'Continuar Aprendiendo',
              subtitle: 'Siguiente lección disponible',
              color: Theme.of(context).colorScheme.primary,
              onTap: () {
                // Navigate to next lesson
              },
            ),
            const SizedBox(height: 12),
            _QuickActionButton(
              icon: Icons.quiz_outlined,
              title: 'Práctica Diaria',
              subtitle: 'Ejercicios de repaso',
              color: Theme.of(context).colorScheme.secondary,
              onTap: () {
                // Navigate to practice
              },
            ),
            const SizedBox(height: 12),
            _QuickActionButton(
              icon: Icons.mic_outlined,
              title: 'Práctica de Conversación',
              subtitle: 'Mejora tu speaking',
              color: Colors.purple,
              onTap: () {
                // Navigate to speaking practice
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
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
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}
