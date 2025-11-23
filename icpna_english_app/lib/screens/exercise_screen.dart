import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../models/user_progress.dart';
import '../services/database_service.dart';

class ExerciseScreen extends StatefulWidget {
  final Lesson lesson;

  const ExerciseScreen({super.key, required this.lesson});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  int _currentExerciseIndex = 0;
  int _score = 0;
  Map<String, dynamic> _userAnswers = {};
  bool _showingResult = false;
  bool _isCorrect = false;

  Exercise get _currentExercise => widget.lesson.exercises[_currentExerciseIndex];
  bool get _isLastExercise => _currentExerciseIndex == widget.lesson.exercises.length - 1;

  void _submitAnswer(dynamic answer) {
    setState(() {
      _userAnswers[_currentExercise.id] = answer;
      _isCorrect = _checkAnswer(answer);
      _showingResult = true;

      if (_isCorrect) {
        _score += 10;
      }
    });
  }

  bool _checkAnswer(dynamic answer) {
    final correctAnswer = _currentExercise.correctAnswer;
    
    if (correctAnswer is List) {
      if (answer is List) {
        return answer.length == correctAnswer.length &&
            answer.every((element) => correctAnswer.contains(element));
      }
      return false;
    }
    
    return answer.toString().toLowerCase().trim() == 
           correctAnswer.toString().toLowerCase().trim();
  }

  void _nextExercise() {
    if (_isLastExercise) {
      _completeExercises();
    } else {
      setState(() {
        _currentExerciseIndex++;
        _showingResult = false;
        _isCorrect = false;
      });
    }
  }

  Future<void> _completeExercises() async {
    final totalExercises = widget.lesson.exercises.length;
    final percentage = (_score / (totalExercises * 10) * 100).toInt();

    // Update lesson progress
    final lessonProgress = LessonProgress(
      lessonId: widget.lesson.id,
      isCompleted: percentage >= 70,
      score: _score,
      attempts: 1,
      completedDate: percentage >= 70 ? DateTime.now() : null,
    );

    await DatabaseService.instance.updateLessonProgress(
      widget.lesson.id,
      lessonProgress,
    );

    // Update user progress
    final userProgress = DatabaseService.instance.getUserProgress();
    if (userProgress != null) {
      await DatabaseService.instance.updateUserProgress(
        userProgress.copyWith(
          totalScore: userProgress.totalScore + _score,
          totalMinutesStudied: userProgress.totalMinutesStudied + widget.lesson.estimatedMinutes,
        ),
      );
      await DatabaseService.instance.updateStreak();
    }

    if (!mounted) return;

    // Show results
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          percentage >= 70 ? '¡Felicidades! 🎉' : '¡Casi lo logras! 💪',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Puntuación: $_score/${totalExercises * 10}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 8),
            Text(
              '$percentage%',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Text(
              percentage >= 70
                  ? '¡Excelente trabajo! Has completado la lección.'
                  : 'Sigue practicando. Necesitas 70% o más para completar la lección.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          if (percentage < 70)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _currentExerciseIndex = 0;
                  _score = 0;
                  _userAnswers = {};
                  _showingResult = false;
                });
              },
              child: const Text('Reintentar'),
            ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Finalizar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ejercicio ${_currentExerciseIndex + 1}/${widget.lesson.exercises.length}'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                'Puntos: $_score',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          LinearProgressIndicator(
            value: (_currentExerciseIndex + 1) / widget.lesson.exercises.length,
            backgroundColor: Colors.grey[200],
          ),
          Expanded(
            child: _buildExerciseContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseContent() {
    switch (_currentExercise.type) {
      case ExerciseType.multipleChoice:
        return _MultipleChoiceExercise(
          exercise: _currentExercise,
          onSubmit: _submitAnswer,
          showingResult: _showingResult,
          isCorrect: _isCorrect,
          onNext: _nextExercise,
          userAnswer: _userAnswers[_currentExercise.id],
        );
      case ExerciseType.fillInTheBlank:
        return _FillInTheBlankExercise(
          exercise: _currentExercise,
          onSubmit: _submitAnswer,
          showingResult: _showingResult,
          isCorrect: _isCorrect,
          onNext: _nextExercise,
        );
      case ExerciseType.trueFalse:
        return _TrueFalseExercise(
          exercise: _currentExercise,
          onSubmit: _submitAnswer,
          showingResult: _showingResult,
          isCorrect: _isCorrect,
          onNext: _nextExercise,
        );
      default:
        return _MultipleChoiceExercise(
          exercise: _currentExercise,
          onSubmit: _submitAnswer,
          showingResult: _showingResult,
          isCorrect: _isCorrect,
          onNext: _nextExercise,
          userAnswer: _userAnswers[_currentExercise.id],
        );
    }
  }
}

class _MultipleChoiceExercise extends StatefulWidget {
  final Exercise exercise;
  final Function(dynamic) onSubmit;
  final bool showingResult;
  final bool isCorrect;
  final VoidCallback onNext;
  final dynamic userAnswer;

  const _MultipleChoiceExercise({
    required this.exercise,
    required this.onSubmit,
    required this.showingResult,
    required this.isCorrect,
    required this.onNext,
    this.userAnswer,
  });

  @override
  State<_MultipleChoiceExercise> createState() => _MultipleChoiceExerciseState();
}

class _MultipleChoiceExerciseState extends State<_MultipleChoiceExercise> {
  String? _selectedAnswer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.quiz,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _getSkillName(widget.exercise.skill),
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.exercise.question,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: widget.exercise.options.length,
              itemBuilder: (context, index) {
                final option = widget.exercise.options[index];
                final isSelected = _selectedAnswer == option;
                final isCorrectAnswer = option == widget.exercise.correctAnswer;
                
                Color? cardColor;
                if (widget.showingResult) {
                  if (isCorrectAnswer) {
                    cardColor = Colors.green.withOpacity(0.1);
                  } else if (isSelected && !widget.isCorrect) {
                    cardColor = Colors.red.withOpacity(0.1);
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    color: cardColor,
                    child: InkWell(
                      onTap: widget.showingResult
                          ? null
                          : () {
                              setState(() {
                                _selectedAnswer = option;
                              });
                            },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected
                                      ? Theme.of(context).colorScheme.primary
                                      : Colors.grey,
                                  width: 2,
                                ),
                                color: isSelected
                                    ? Theme.of(context).colorScheme.primary
                                    : Colors.transparent,
                              ),
                              child: isSelected
                                  ? const Icon(
                                      Icons.check,
                                      size: 16,
                                      color: Colors.white,
                                    )
                                  : null,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                option,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            if (widget.showingResult && isCorrectAnswer)
                              const Icon(Icons.check_circle, color: Colors.green),
                            if (widget.showingResult && isSelected && !widget.isCorrect)
                              const Icon(Icons.cancel, color: Colors.red),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (widget.showingResult) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.isCorrect
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        widget.isCorrect ? Icons.check_circle : Icons.cancel,
                        color: widget.isCorrect ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.isCorrect ? '¡Correcto!' : 'Incorrecto',
                        style: TextStyle(
                          color: widget.isCorrect ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  if (widget.exercise.explanation != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      widget.exercise.explanation!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.showingResult
                  ? widget.onNext
                  : (_selectedAnswer != null
                      ? () => widget.onSubmit(_selectedAnswer)
                      : null),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: Text(
                widget.showingResult ? 'Continuar' : 'Verificar',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getSkillName(Skill skill) {
    switch (skill) {
      case Skill.grammar:
        return 'Gramática';
      case Skill.vocabulary:
        return 'Vocabulario';
      case Skill.reading:
        return 'Lectura';
      case Skill.listening:
        return 'Escucha';
      case Skill.speaking:
        return 'Conversación';
      case Skill.writing:
        return 'Escritura';
    }
  }
}

class _FillInTheBlankExercise extends StatefulWidget {
  final Exercise exercise;
  final Function(dynamic) onSubmit;
  final bool showingResult;
  final bool isCorrect;
  final VoidCallback onNext;

  const _FillInTheBlankExercise({
    required this.exercise,
    required this.onSubmit,
    required this.showingResult,
    required this.isCorrect,
    required this.onNext,
  });

  @override
  State<_FillInTheBlankExercise> createState() => _FillInTheBlankExerciseState();
}

class _FillInTheBlankExerciseState extends State<_FillInTheBlankExercise> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Complete la frase',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.exercise.question,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (widget.exercise.options.isNotEmpty) ...[
            Text(
              'Opciones:',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.exercise.options.map((option) {
                return Chip(
                  label: Text(option),
                  backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
          TextField(
            controller: _controller,
            enabled: !widget.showingResult,
            decoration: const InputDecoration(
              hintText: 'Escribe tu respuesta aquí...',
              labelText: 'Respuesta',
            ),
            textCapitalization: TextCapitalization.none,
            autocorrect: false,
          ),
          const Spacer(),
          if (widget.showingResult) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.isCorrect
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        widget.isCorrect ? Icons.check_circle : Icons.cancel,
                        color: widget.isCorrect ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.isCorrect ? '¡Correcto!' : 'Incorrecto',
                        style: TextStyle(
                          color: widget.isCorrect ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  if (!widget.isCorrect) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Respuesta correcta: ${widget.exercise.correctAnswer}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                  if (widget.exercise.explanation != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      widget.exercise.explanation!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.showingResult
                  ? widget.onNext
                  : (_controller.text.isNotEmpty
                      ? () => widget.onSubmit(_controller.text)
                      : null),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: Text(
                widget.showingResult ? 'Continuar' : 'Verificar',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrueFalseExercise extends StatefulWidget {
  final Exercise exercise;
  final Function(dynamic) onSubmit;
  final bool showingResult;
  final bool isCorrect;
  final VoidCallback onNext;

  const _TrueFalseExercise({
    required this.exercise,
    required this.onSubmit,
    required this.showingResult,
    required this.isCorrect,
    required this.onNext,
  });

  @override
  State<_TrueFalseExercise> createState() => _TrueFalseExerciseState();
}

class _TrueFalseExerciseState extends State<_TrueFalseExercise> {
  bool? _selectedAnswer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Verdadero o Falso',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.exercise.question,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _OptionCard(
                  label: 'Verdadero',
                  icon: Icons.check,
                  color: Colors.green,
                  isSelected: _selectedAnswer == true,
                  onTap: widget.showingResult
                      ? null
                      : () => setState(() => _selectedAnswer = true),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _OptionCard(
                  label: 'Falso',
                  icon: Icons.close,
                  color: Colors.red,
                  isSelected: _selectedAnswer == false,
                  onTap: widget.showingResult
                      ? null
                      : () => setState(() => _selectedAnswer = false),
                ),
              ),
            ],
          ),
          const Spacer(),
          if (widget.showingResult) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: widget.isCorrect
                    ? Colors.green.withOpacity(0.1)
                    : Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        widget.isCorrect ? Icons.check_circle : Icons.cancel,
                        color: widget.isCorrect ? Colors.green : Colors.red,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        widget.isCorrect ? '¡Correcto!' : 'Incorrecto',
                        style: TextStyle(
                          color: widget.isCorrect ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  if (widget.exercise.explanation != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      widget.exercise.explanation!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: widget.showingResult
                  ? widget.onNext
                  : (_selectedAnswer != null
                      ? () => widget.onSubmit(_selectedAnswer)
                      : null),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
              child: Text(
                widget.showingResult ? 'Continuar' : 'Verificar',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final VoidCallback? onTap;

  const _OptionCard({
    required this.label,
    required this.icon,
    required this.color,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isSelected ? color.withOpacity(0.1) : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected ? color : color.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 48,
                  color: isSelected ? Colors.white : color,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? color : null,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
