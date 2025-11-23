# 🚀 Guía de Expansión y Mejoras

## Cómo Agregar Más Contenido a la App

---

## 📚 Agregar Nuevas Lecciones

### Ubicación
Edita: `lib/services/icpna_content_service.dart`

### Estructura de una Lección

```dart
Lesson(
  id: 'a1_u4',  // ID único
  title: 'Colors and Shapes',  // Título
  description: 'Learn colors and basic shapes',  // Descripción
  level: Level.a1,  // Nivel (a1, a2, b1, b2)
  unit: 4,  // Número de unidad
  objectives: [
    'Identify common colors',
    'Describe objects using colors',
    'Recognize basic shapes',
  ],
  vocabulary: [
    // Agregar palabras aquí
  ],
  grammar: [
    // Agregar puntos gramaticales aquí
  ],
  exercises: [
    // Agregar ejercicios aquí
  ],
  estimatedMinutes: 30,
)
```

### Ejemplo Completo de Nueva Lección

```dart
// Agregar en getA1Lessons()
Lesson(
  id: 'a1_u4',
  title: 'Colors and Shapes',
  description: 'Learn to identify and describe colors and shapes',
  level: Level.a1,
  unit: 4,
  objectives: [
    'Name 10 basic colors in English',
    'Describe objects using colors',
    'Identify common shapes',
  ],
  vocabulary: [
    VocabularyItem(
      word: 'Red',
      translation: 'Rojo',
      pronunciation: '/red/',
      partOfSpeech: 'adjective',
      examples: [
        'The apple is red.',
        'I like red cars.',
      ],
    ),
    VocabularyItem(
      word: 'Blue',
      translation: 'Azul',
      pronunciation: '/bluː/',
      partOfSpeech: 'adjective',
      examples: [
        'The sky is blue.',
        'She has blue eyes.',
      ],
    ),
    // ... más vocabulario
  ],
  grammar: [
    GrammarPoint(
      title: 'Adjectives - Colors',
      explanation: 'Colors are adjectives that describe nouns.',
      examples: [
        'The red car is fast.',
        'I bought a blue shirt.',
        'They live in a white house.',
      ],
      rules: [
        'Colors go before nouns',
        'Colors don\'t change with plural nouns',
        'Use "a/an" before singular countable nouns',
      ],
      tip: 'In English, adjectives don\'t have plural forms!',
    ),
  ],
  exercises: [
    Exercise(
      id: 'a1_u4_ex1',
      type: ExerciseType.multipleChoice,
      question: 'What color is the sky?\n"The sky is _____."',
      options: ['red', 'blue', 'green', 'yellow'],
      correctAnswer: 'blue',
      skill: Skill.vocabulary,
    ),
    Exercise(
      id: 'a1_u4_ex2',
      type: ExerciseType.fillInTheBlank,
      question: 'Complete: "The apple is _____."',
      options: ['red', 'blue', 'green', 'yellow'],
      correctAnswer: 'red',
      skill: Skill.grammar,
    ),
  ],
  estimatedMinutes: 30,
)
```

---

## 🎯 Tipos de Ejercicios Disponibles

### 1. Opción Múltiple (multipleChoice)

```dart
Exercise(
  id: 'unique_id',
  type: ExerciseType.multipleChoice,
  question: '¿Cuál es correcto?\n"I _____ a student."',
  options: ['am', 'is', 'are', 'be'],
  correctAnswer: 'am',
  explanation: 'Use "am" with "I"',
  skill: Skill.grammar,
)
```

### 2. Completar Espacio (fillInTheBlank)

```dart
Exercise(
  id: 'unique_id',
  type: ExerciseType.fillInTheBlank,
  question: 'Complete: "She _____ to school."',
  options: ['go', 'goes', 'going', 'went'],  // Pistas opcionales
  correctAnswer: 'goes',
  explanation: 'Add -es for third person singular',
  skill: Skill.grammar,
)
```

### 3. Verdadero/Falso (trueFalse)

```dart
Exercise(
  id: 'unique_id',
  type: ExerciseType.trueFalse,
  question: '"I am" is correct English.',
  options: [],  // No se usa para true/false
  correctAnswer: true,  // true o false
  explanation: 'Yes, "I am" is the correct form',
  skill: Skill.grammar,
)
```

---

## 🎨 Personalizar Temas

### Ubicación
Edita: `lib/theme/app_theme.dart`

### Cambiar Colores Principales

```dart
class AppTheme {
  // Cambia estos valores
  static const Color primaryColor = Color(0xFF2196F3);  // Azul
  static const Color secondaryColor = Color(0xFF4CAF50);  // Verde
  static const Color accentColor = Color(0xFFFF9800);  // Naranja
  
  // Tus colores personalizados
  static const Color primaryColor = Color(0xFFE91E63);  // Rosa
  static const Color secondaryColor = Color(0xFF9C27B0);  // Púrpura
  static const Color accentColor = Color(0xFFFFC107);  // Ámbar
}
```

### Cambiar Fuente

```dart
textTheme: GoogleFonts.poppinsTextTheme()  // Actual

// Cambiar a:
textTheme: GoogleFonts.robotoTextTheme()
textTheme: GoogleFonts.openSansTextTheme()
textTheme: GoogleFonts.montserratTextTheme()
```

---

## 🔊 Agregar Archivos de Audio

### 1. Agregar archivos en assets

```
assets/
  audio/
    vocabulary/
      hello.mp3
      goodbye.mp3
    listening/
      conversation1.mp3
```

### 2. Actualizar pubspec.yaml

```yaml
flutter:
  assets:
    - assets/audio/vocabulary/
    - assets/audio/listening/
```

### 3. Usar en VocabularyItem

```dart
VocabularyItem(
  word: 'Hello',
  translation: 'Hola',
  pronunciation: '/həˈloʊ/',
  partOfSpeech: 'interjection',
  examples: ['Hello! How are you?'],
  audioPath: 'assets/audio/vocabulary/hello.mp3',  // Agregar ruta
)
```

### 4. Reproducir audio

```dart
// En vocabulary_screen.dart o lesson_detail_screen.dart
final player = AudioPlayer();
await player.play(AssetSource('audio/vocabulary/hello.mp3'));
```

---

## 🖼️ Agregar Imágenes

### 1. Agregar en assets

```
assets/
  images/
    vocabulary/
      apple.png
      dog.png
    illustrations/
      grammar_present_simple.png
```

### 2. Usar en VocabularyItem

```dart
VocabularyItem(
  word: 'Apple',
  translation: 'Manzana',
  pronunciation: '/ˈæpəl/',
  partOfSpeech: 'noun',
  examples: ['I eat an apple every day.'],
  imagePath: 'assets/images/vocabulary/apple.png',
)
```

### 3. Mostrar imagen

```dart
// En vocabulary_screen.dart
if (item.imagePath != null)
  Image.asset(
    item.imagePath!,
    width: 100,
    height: 100,
  )
```

---

## 🎮 Agregar Nuevo Tipo de Ejercicio

### 1. Agregar enum en lesson.dart

```dart
enum ExerciseType {
  multipleChoice,
  fillInTheBlank,
  trueFalse,
  matching,
  ordering,
  listening,
  speaking,
  writing,
  dragAndDrop,  // NUEVO
}
```

### 2. Crear widget en exercise_screen.dart

```dart
class _DragAndDropExercise extends StatefulWidget {
  final Exercise exercise;
  final Function(dynamic) onSubmit;
  final bool showingResult;
  final bool isCorrect;
  final VoidCallback onNext;

  const _DragAndDropExercise({
    required this.exercise,
    required this.onSubmit,
    required this.showingResult,
    required this.isCorrect,
    required this.onNext,
  });

  @override
  State<_DragAndDropExercise> createState() => _DragAndDropExerciseState();
}

class _DragAndDropExerciseState extends State<_DragAndDropExercise> {
  // Implementar lógica de drag and drop
  @override
  Widget build(BuildContext context) {
    // UI del ejercicio
  }
}
```

### 3. Agregar case en exercise_screen.dart

```dart
Widget _buildExerciseContent() {
  switch (_currentExercise.type) {
    case ExerciseType.multipleChoice:
      return _MultipleChoiceExercise(...);
    case ExerciseType.fillInTheBlank:
      return _FillInTheBlankExercise(...);
    case ExerciseType.dragAndDrop:  // NUEVO
      return _DragAndDropExercise(...);
    default:
      return _MultipleChoiceExercise(...);
  }
}
```

---

## 🏆 Agregar Logros

### 1. Definir logros

```dart
// En algún lugar de services/
class AchievementService {
  static List<Achievement> getAllAchievements() {
    return [
      Achievement(
        id: 'first_lesson',
        title: 'Primera Lección',
        description: 'Completaste tu primera lección',
        icon: '🎓',
        earnedDate: DateTime.now(),
      ),
      Achievement(
        id: 'streak_7',
        title: 'Semana Completa',
        description: 'Estudiaste 7 días seguidos',
        icon: '🔥',
        earnedDate: DateTime.now(),
      ),
      // Más logros...
    ];
  }
}
```

### 2. Verificar logros

```dart
// En database_service.dart
Future<void> checkAchievements() async {
  final progress = getUserProgress();
  final achievements = <Achievement>[];
  
  // Primera lección
  if (progress.lessonsProgress.isNotEmpty) {
    achievements.add(Achievement(
      id: 'first_lesson',
      title: 'Primera Lección',
      description: 'Completaste tu primera lección',
      icon: '🎓',
      earnedDate: DateTime.now(),
    ));
  }
  
  // Racha de 7 días
  if (progress.streak >= 7) {
    achievements.add(Achievement(
      id: 'streak_7',
      title: 'Semana Completa',
      description: 'Estudiaste 7 días seguidos',
      icon: '🔥',
      earnedDate: DateTime.now(),
    ));
  }
  
  await updateUserProgress(progress.copyWith(
    achievements: achievements,
  ));
}
```

---

## 📊 Agregar Más Estadísticas

### 1. Nuevo campo en UserProgress

```dart
// En user_progress.dart
@HiveField(10)
final int totalExercises;

@HiveField(11)
final int correctAnswers;
```

### 2. Calcular en database_service.dart

```dart
double getAccuracyRate() {
  final progress = getUserProgress();
  if (progress.totalExercises == 0) return 0;
  return progress.correctAnswers / progress.totalExercises * 100;
}
```

### 3. Mostrar en progress_screen.dart

```dart
_StatCard(
  icon: Icons.percent,
  title: 'Precisión',
  value: '${getAccuracyRate().toInt()}%',
  subtitle: 'de respuestas correctas',
  color: Colors.purple,
)
```

---

## 🌐 Traducir la App

### 1. Crear archivo de traducciones

```dart
// lib/l10n/app_localizations.dart
class AppLocalizations {
  static Map<String, String> es = {
    'home': 'Inicio',
    'lessons': 'Lecciones',
    'vocabulary': 'Vocabulario',
    'progress': 'Progreso',
    // ... más traducciones
  };
  
  static Map<String, String> en = {
    'home': 'Home',
    'lessons': 'Lessons',
    'vocabulary': 'Vocabulary',
    'progress': 'Progress',
    // ... más traducciones
  };
}
```

### 2. Usar en la app

```dart
Text(AppLocalizations.es['home']!)
```

---

## 📱 Agregar Nuevas Pantallas

### 1. Crear archivo

```dart
// lib/screens/flashcards_screen.dart
import 'package:flutter/material.dart';

class FlashcardsScreen extends StatelessWidget {
  const FlashcardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcards'),
      ),
      body: Center(
        child: Text('Pantalla de Flashcards'),
      ),
    );
  }
}
```

### 2. Agregar navegación

```dart
// En home_screen.dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const FlashcardsScreen(),
  ),
);
```

---

## 🎯 Ideas de Funcionalidades Nuevas

### 1. Sistema de Niveles por XP
```dart
class LevelSystem {
  static int calculateLevel(int xp) {
    return (xp / 100).floor() + 1;
  }
  
  static int xpForNextLevel(int currentLevel) {
    return currentLevel * 100;
  }
}
```

### 2. Desafíos Diarios
```dart
class DailyChallenge {
  final String title;
  final String description;
  final int xpReward;
  final bool completed;
  
  static DailyChallenge getTodaysChallenge() {
    // Generar desafío aleatorio
    return DailyChallenge(...);
  }
}
```

### 3. Modo de Juego Rápido
```dart
class QuickGame {
  // 10 preguntas rápidas
  // Contra reloj
  // Tabla de clasificación local
}
```

### 4. Grabación de Voz
```dart
// Usar paquete: record
final recorder = Record();
await recorder.start();
// ... grabar
await recorder.stop();
```

### 5. Exportar Progreso PDF
```dart
// Usar paquete: pdf
final pdf = pw.Document();
pdf.addPage(
  pw.Page(
    build: (pw.Context context) {
      return pw.Center(
        child: pw.Text('Reporte de Progreso'),
      );
    },
  ),
);
```

---

## 📦 Paquetes Útiles para Agregar

```yaml
dependencies:
  # Grabación de audio
  record: ^5.0.0
  
  # Reconocimiento de voz
  speech_to_text: ^6.5.1
  
  # Generar PDFs
  pdf: ^3.10.7
  
  # Compartir
  share_plus: ^7.2.1
  
  # Animaciones avanzadas
  lottie: ^2.7.0
  
  # Gráficos avanzados
  syncfusion_flutter_charts: ^24.1.41
  
  # Markdown
  flutter_markdown: ^0.6.18
```

---

## ✅ Checklist de Nueva Feature

Cuando agregues algo nuevo:

- [ ] Código escrito y probado
- [ ] Comentarios agregados
- [ ] Sin errores de análisis (`flutter analyze`)
- [ ] Probado en debug y release
- [ ] Documentación actualizada
- [ ] README actualizado si es necesario

---

**¡Ahora tienes todas las herramientas para expandir la app!** 🚀
