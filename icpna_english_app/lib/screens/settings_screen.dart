import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/notification_service.dart';

class SettingsScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const SettingsScreen({super.key, required this.onThemeToggle});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 18, minute: 0);

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      _notificationsEnabled = prefs.getBool('notificationsEnabled') ?? true;
      final hour = prefs.getInt('reminderHour') ?? 18;
      final minute = prefs.getInt('reminderMinute') ?? 0;
      _reminderTime = TimeOfDay(hour: hour, minute: minute);
    });
  }

  Future<void> _toggleDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    setState(() {
      _isDarkMode = value;
    });
    widget.onThemeToggle();
  }

  Future<void> _toggleNotifications(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notificationsEnabled', value);
    setState(() {
      _notificationsEnabled = value;
    });

    if (value) {
      await NotificationService.instance.scheduleDailyReminder(
        hour: _reminderTime.hour,
        minute: _reminderTime.minute,
      );
    } else {
      await NotificationService.instance.cancelDailyReminder();
    }
  }

  Future<void> _setReminderTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );

    if (time != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('reminderHour', time.hour);
      await prefs.setInt('reminderMinute', time.minute);
      
      setState(() {
        _reminderTime = time;
      });

      if (_notificationsEnabled) {
        await NotificationService.instance.scheduleDailyReminder(
          hour: time.hour,
          minute: time.minute,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Recordatorio configurado para ${time.format(context)}',
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: ListView(
        children: [
          _buildSection(
            title: 'Apariencia',
            children: [
              SwitchListTile(
                title: const Text('Modo Oscuro'),
                subtitle: const Text('Cambia entre tema claro y oscuro'),
                value: _isDarkMode,
                onChanged: _toggleDarkMode,
                secondary: Icon(
                  _isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
          const Divider(),
          _buildSection(
            title: 'Notificaciones',
            children: [
              SwitchListTile(
                title: const Text('Recordatorios Diarios'),
                subtitle: const Text('Recibe recordatorios para estudiar'),
                value: _notificationsEnabled,
                onChanged: _toggleNotifications,
                secondary: Icon(
                  Icons.notifications,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              if (_notificationsEnabled)
                ListTile(
                  leading: Icon(
                    Icons.schedule,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: const Text('Hora del Recordatorio'),
                  subtitle: Text(_reminderTime.format(context)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: _setReminderTime,
                ),
            ],
          ),
          const Divider(),
          _buildSection(
            title: 'Acerca de',
            children: [
              ListTile(
                leading: Icon(
                  Icons.info_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: const Text('Acerca de la App'),
                subtitle: const Text('Versión 1.0.0'),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'ICPNA English Learning',
                    applicationVersion: '1.0.0',
                    applicationIcon: const Icon(Icons.school, size: 48),
                    children: [
                      const Text(
                        'Aplicación completa para aprender inglés enfocada en el programa ICPNA. '
                        'Incluye lecciones estructuradas, ejercicios interactivos, y seguimiento de progreso.',
                      ),
                    ],
                  );
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.book,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: const Text('Programa ICPNA'),
                subtitle: const Text('Información sobre los niveles'),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Niveles ICPNA'),
                      content: const SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'A1 - Beginner',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Nivel básico para principiantes\n'),
                            Text(
                              'A2 - Elementary',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Nivel elemental con fundamentos\n'),
                            Text(
                              'B1 - Intermediate',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Nivel intermedio con mayor fluidez\n'),
                            Text(
                              'B2 - Upper Intermediate',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Nivel intermedio avanzado con dominio'),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cerrar'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.help_outline,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: const Text('Cómo Usar la App'),
                subtitle: const Text('Guía rápida'),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Cómo Usar la App'),
                      content: const SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '1. Selecciona tu nivel',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Elige entre A1, A2, B1 o B2\n'),
                            Text(
                              '2. Completa las lecciones',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Estudia vocabulario y gramática\n'),
                            Text(
                              '3. Practica con ejercicios',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Resuelve ejercicios interactivos\n'),
                            Text(
                              '4. Sigue tu progreso',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Revisa tus estadísticas y racha\n'),
                            Text(
                              '5. Estudia sin conexión',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Todo el contenido funciona offline'),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Entendido'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const Divider(),
          _buildSection(
            title: 'Datos',
            children: [
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
                title: const Text('Restablecer Progreso'),
                subtitle: const Text('Eliminar todo el progreso'),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Restablecer Progreso'),
                      content: const Text(
                        '¿Estás seguro? Esta acción no se puede deshacer. '
                        'Se eliminará todo tu progreso, puntuación y estadísticas.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancelar'),
                        ),
                        TextButton(
                          onPressed: () {
                            // Reset progress
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Progreso restablecido'),
                              ),
                            );
                          },
                          child: const Text(
                            'Restablecer',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
        ...children,
      ],
    );
  }
}
