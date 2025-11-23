// ICPNA Complete Curriculum Data - SIMPLIFIED VERSION
// Levels B01-B12 (Basic Program)
// Based on World Link 3rd Edition
// THIS FILE CONTAINS PLACEHOLDER STRUCTURE FOR ALL LEVELS

import '../models/lesson.dart';

class ICPNAFullCurriculum {
  // Get all lessons for all levels
  static List<Lesson> getAllLessons() {
    return [
      ...getB01Lessons(),
      ...getB02Lessons(),
      ...getB03Lessons(),
      ...getB04Lessons(),
      ...getB05Lessons(),
      ...getB06Lessons(),
      ...getB07Lessons(),
      ...getB08Lessons(),
      ...getB09Lessons(),
      ...getB10Lessons(),
      ...getB11Lessons(),
      ...getB12Lessons(),
    ];
  }

  // ============================================================================
  // B01 - BASIC ONE (World Link Red) - SAMPLE LESSON
  // ============================================================================
  static List<Lesson> getB01Lessons() {
    return [
      Lesson(
        id: 'b01_intro',
        title: 'B01: Introductions & Greetings',
        level: Level.a1,
        unit: 1,
        description: 'Learn basic greetings, introduce yourself, and use the verb "be"',
        objectives: [
          'Use common greetings',
          'Introduce yourself',
          'Use subject pronouns',
          'Form simple sentences with "be"',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Hello',
            translation: 'Hola',
            pronunciation: 'həˈloʊ',
            partOfSpeech: 'interjection',
            examples: ['Hello, how are you?', 'Hello, my name is Carlos.'],
          ),
          VocabularyItem(
            word: 'Student',
            translation: 'Estudiante',
            pronunciation: 'ˈstuːdənt',
            partOfSpeech: 'noun',
            examples: ['I am a student.', 'She is a good student.'],
          ),
          VocabularyItem(
            word: 'Teacher',
            translation: 'Profesor/Profesora',
            pronunciation: 'ˈtiːtʃər',
            partOfSpeech: 'noun',
            examples: ['My teacher is friendly.', 'He is a teacher.'],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Subject Pronouns',
            explanation: 'Subject pronouns replace the subject in a sentence.',
            examples: [
              'I am a student.',
              'You are my friend.',
              'He is a teacher.',
            ],
            rules: [
              'I, you, he, she, it, we, they',
              'Use before verbs',
              'Replace noun subjects',
            ],
          ),
          GrammarPoint(
            title: 'Verb "be" - Present',
            explanation: 'The verb "be" changes form depending on the subject.',
            examples: [
              'I am / I\'m Carlos.',
              'You are / You\'re a student.',
              'He is / He\'s from Peru.',
            ],
            rules: [
              'I am',
              'You/We/They are',
              'He/She/It is',
              'Contractions: I\'m, you\'re, he\'s',
            ],
          ),
        ],
        exercises: [
          Exercise(
            id: 'b01_ex1',
            type: ExerciseType.multipleChoice,
            question: 'I _____ a student.',
            options: ['am', 'is', 'are', 'be'],
            correctAnswer: 'am',
            explanation: 'Use "am" with "I".',
            skill: Skill.grammar,
          ),
          Exercise(
            id: 'b01_ex2',
            type: ExerciseType.fillInTheBlank,
            question: 'My _____ is Maria.',
            options: [],
            correctAnswer: 'name',
            explanation: 'We use "name" to introduce ourselves.',
            skill: Skill.vocabulary,
          ),
        ],
        estimatedMinutes: 60,
      ),
    ];
  }

  // ============================================================================
  // B02 - BASIC TWO (World Link Red)
  // ============================================================================
  static List<Lesson> getB02Lessons() {
    return [
      Lesson(
        id: 'b02_activities',
        title: 'B02: Present Continuous',
        level: Level.a1,
        unit: 2,
        description: 'Describe actions happening now with present continuous',
        objectives: [
          'Use present continuous tense',
          'Describe current actions',
          'Talk about what people are doing',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Studying',
            translation: 'Estudiando',
            pronunciation: 'ˈstʌdiɪŋ',
            partOfSpeech: 'verb (gerund)',
            examples: ['I am studying English.', 'She is studying for the test.'],
          ),
          VocabularyItem(
            word: 'Working',
            translation: 'Trabajando',
            pronunciation: 'ˈwɜrkɪŋ',
            partOfSpeech: 'verb (gerund)',
            examples: ['He is working now.', 'They are working together.'],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Present Continuous',
            explanation: 'Use to describe actions happening right now.',
            examples: [
              'I am studying.',
              'She is working.',
              'They are playing.',
            ],
            rules: [
              'Subject + be + verb-ing',
              'I am/You are/He is + verb-ing',
              'For actions happening now',
            ],
          ),
        ],
        exercises: [
          Exercise(
            id: 'b02_ex1',
            type: ExerciseType.multipleChoice,
            question: 'She _____ English now.',
            options: ['study', 'studying', 'is studying', 'studies'],
            correctAnswer: 'is studying',
            explanation: 'Present continuous: be + verb-ing',
            skill: Skill.grammar,
          ),
        ],
        estimatedMinutes: 60,
      ),
    ];
  }

  // ============================================================================
  // B03-B12 - PLACEHOLDER LESSONS
  // Note: Add content following the same structure as B01-B02
  // ============================================================================
  
  static List<Lesson> getB03Lessons() {
    return [
      _createPlaceholderLesson('b03', 'B03: Daily Routines & Time', Level.a1, 3),
    ];
  }

  static List<Lesson> getB04Lessons() {
    return [
      _createPlaceholderLesson('b04', 'B04: Home & Furniture', Level.a1, 4),
    ];
  }

  static List<Lesson> getB05Lessons() {
    return [
      _createPlaceholderLesson('b05', 'B05: Describing People', Level.a2, 5),
    ];
  }

  static List<Lesson> getB06Lessons() {
    return [
      _createPlaceholderLesson('b06', 'B06: Comparatives & Superlatives', Level.a2, 6),
    ];
  }

  static List<Lesson> getB07Lessons() {
    return [
      _createPlaceholderLesson('b07', 'B07: Simple Past', Level.a2, 7),
    ];
  }

  static List<Lesson> getB08Lessons() {
    return [
      _createPlaceholderLesson('b08', 'B08: Future Plans', Level.a2, 8),
    ];
  }

  static List<Lesson> getB09Lessons() {
    return [
      _createPlaceholderLesson('b09', 'B09: Present Perfect', Level.b1, 9),
    ];
  }

  static List<Lesson> getB10Lessons() {
    return [
      _createPlaceholderLesson('b10', 'B10: Too & Enough', Level.b1, 10),
    ];
  }

  static List<Lesson> getB11Lessons() {
    return [
      _createPlaceholderLesson('b11', 'B11: Past Continuous', Level.b1, 11),
    ];
  }

  static List<Lesson> getB12Lessons() {
    return [
      _createPlaceholderLesson('b12', 'B12: Review & Consolidation', Level.b1, 12),
    ];
  }

  // Helper function to create placeholder lessons
  static Lesson _createPlaceholderLesson(String id, String title, Level level, int unit) {
    return Lesson(
      id: id,
      title: title,
      level: level,
      unit: unit,
      description: 'ICPNA Level $id - Content coming soon. This is a placeholder lesson.',
      objectives: [
        'Complete grammar exercises',
        'Practice vocabulary',
        'Improve communication skills',
      ],
      vocabulary: [
        VocabularyItem(
          word: 'Example',
          translation: 'Ejemplo',
          pronunciation: 'ɪɡˈzæmpəl',
          partOfSpeech: 'noun',
          examples: ['This is an example.', 'For example, you can say hello.'],
        ),
      ],
      grammar: [
        GrammarPoint(
          title: 'Grammar Point',
          explanation: 'This is a placeholder. Full content will be added soon.',
          examples: ['Example sentence 1.', 'Example sentence 2.'],
          rules: ['Rule 1', 'Rule 2'],
        ),
      ],
      exercises: [
        Exercise(
          id: '${id}_ex1',
          type: ExerciseType.multipleChoice,
          question: 'This is a sample question for $title.',
          options: ['Option A', 'Option B', 'Option C', 'Option D'],
          correctAnswer: 'Option A',
          explanation: 'This is the correct answer.',
          skill: Skill.grammar,
        ),
      ],
      estimatedMinutes: 60,
    );
  }

  // Get lessons by level
  static List<Lesson> getLessonsByLevel(Level level) {
    return getAllLessons().where((lesson) => lesson.level == level).toList();
  }

  // Get lesson by ID
  static Lesson? getLessonById(String id) {
    try {
      return getAllLessons().firstWhere((lesson) => lesson.id == id);
    } catch (e) {
      return null;
    }
  }
}
