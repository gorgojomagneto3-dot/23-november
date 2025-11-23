import '../models/lesson.dart';
import '../data/icpna_full_curriculum.dart';

class ICPNAContentService {
  // Get all lessons (now includes ICPNA B01-B12 curriculum + original demo lessons)
  static List<Lesson> getAllLessons() {
    return [
      ...ICPNAFullCurriculum.getAllLessons(), // ICPNA official B01-B12 curriculum
      ...getA1Lessons(), // Original demo lessons
      ...getA2Lessons(),
      ...getB1Lessons(),
      ...getB2Lessons(),
    ];
  }

  static List<Lesson> getA1Lessons() {
    return [
      Lesson(
        id: 'a1_u1',
        title: 'Greetings and Introductions',
        description: 'Learn how to greet people and introduce yourself',
        level: Level.a1,
        unit: 1,
        objectives: [
          'Use common greetings',
          'Introduce yourself and others',
          'Ask and answer basic personal questions',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Hello',
            translation: 'Hola',
            pronunciation: '/həˈloʊ/',
            partOfSpeech: 'interjection',
            examples: [
              'Hello! How are you?',
              'Hello, my name is Maria.',
            ],
          ),
          VocabularyItem(
            word: 'Goodbye',
            translation: 'Adiós',
            pronunciation: '/ɡʊdˈbaɪ/',
            partOfSpeech: 'interjection',
            examples: [
              'Goodbye! See you tomorrow.',
              'Goodbye, have a nice day!',
            ],
          ),
          VocabularyItem(
            word: 'Name',
            translation: 'Nombre',
            pronunciation: '/neɪm/',
            partOfSpeech: 'noun',
            examples: [
              'What is your name?',
              'My name is John.',
            ],
          ),
          VocabularyItem(
            word: 'Nice',
            translation: 'Agradable',
            pronunciation: '/naɪs/',
            partOfSpeech: 'adjective',
            examples: [
              'Nice to meet you!',
              'Have a nice day!',
            ],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Subject Pronouns',
            explanation: 'Subject pronouns replace nouns as the subject of a sentence.',
            examples: [
              'I am a student.',
              'You are my friend.',
              'He/She/It is nice.',
              'We are happy.',
              'They are teachers.',
            ],
            rules: [
              'I - yo',
              'You - tú/usted',
              'He - él',
              'She - ella',
              'It - eso/ello',
              'We - nosotros',
              'They - ellos/ellas',
            ],
            tip: 'Always capitalize "I" in English!',
          ),
          GrammarPoint(
            title: 'Verb "to be" - Present Simple',
            explanation: 'The verb "to be" is used to describe or identify people and things.',
            examples: [
              'I am (I\'m) a student.',
              'You are (You\'re) kind.',
              'He is (He\'s) my brother.',
              'We are (We\'re) friends.',
            ],
            rules: [
              'I am / I\'m',
              'You are / You\'re',
              'He/She/It is / He\'s/She\'s/It\'s',
              'We are / We\'re',
              'They are / They\'re',
            ],
          ),
        ],
        exercises: [
          Exercise(
            id: 'a1_u1_ex1',
            type: ExerciseType.multipleChoice,
            question: 'Choose the correct greeting:\n"_____, how are you?"',
            options: ['Hello', 'Goodbye', 'Thank', 'Please'],
            correctAnswer: 'Hello',
            skill: Skill.vocabulary,
          ),
          Exercise(
            id: 'a1_u1_ex2',
            type: ExerciseType.fillInTheBlank,
            question: 'Complete: "My _____ is Maria."',
            options: ['name', 'age', 'color', 'friend'],
            correctAnswer: 'name',
            skill: Skill.grammar,
          ),
          Exercise(
            id: 'a1_u1_ex3',
            type: ExerciseType.multipleChoice,
            question: 'Choose the correct form:\n"I _____ a student."',
            options: ['am', 'is', 'are', 'be'],
            correctAnswer: 'am',
            explanation: 'Use "am" with "I"',
            skill: Skill.grammar,
          ),
          Exercise(
            id: 'a1_u1_ex4',
            type: ExerciseType.multipleChoice,
            question: 'What is the correct response to "Nice to meet you"?',
            options: [
              'Nice to meet you too!',
              'Goodbye!',
              'My name is John.',
              'I am fine.',
            ],
            correctAnswer: 'Nice to meet you too!',
            skill: Skill.speaking,
          ),
        ],
        estimatedMinutes: 30,
      ),
      Lesson(
        id: 'a1_u2',
        title: 'Numbers and Age',
        description: 'Learn numbers 1-100 and how to talk about age',
        level: Level.a1,
        unit: 2,
        objectives: [
          'Count from 1 to 100',
          'Ask and answer about age',
          'Use numbers in everyday situations',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Number',
            translation: 'Número',
            pronunciation: '/ˈnʌmbər/',
            partOfSpeech: 'noun',
            examples: [
              'What is your phone number?',
              'The number is twenty.',
            ],
          ),
          VocabularyItem(
            word: 'Age',
            translation: 'Edad',
            pronunciation: '/eɪdʒ/',
            partOfSpeech: 'noun',
            examples: [
              'How old are you?',
              'What is your age?',
            ],
          ),
          VocabularyItem(
            word: 'Years old',
            translation: 'Años',
            pronunciation: '/jɪrz oʊld/',
            partOfSpeech: 'phrase',
            examples: [
              'I am 25 years old.',
              'She is 18 years old.',
            ],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Numbers 1-20',
            explanation: 'Basic numbers in English',
            examples: [
              '1 = one, 2 = two, 3 = three',
              '11 = eleven, 12 = twelve, 13 = thirteen',
              '20 = twenty',
            ],
            rules: [
              'Learn numbers 1-12 by memory',
              'Numbers 13-19 end in "-teen"',
              'Numbers 20, 30, 40... end in "-ty"',
            ],
          ),
          GrammarPoint(
            title: 'Asking about Age',
            explanation: 'How to ask and answer questions about age',
            examples: [
              'Q: How old are you? A: I am 20 years old.',
              'Q: How old is she? A: She is 25 years old.',
            ],
            rules: [
              'Use "How old...?" to ask about age',
              'Always include "years old" in the answer',
            ],
            tip: 'You can also say "I\'m 20" (without "years old") informally',
          ),
        ],
        exercises: [
          Exercise(
            id: 'a1_u2_ex1',
            type: ExerciseType.multipleChoice,
            question: 'How do you write "15" in words?',
            options: ['fiveteen', 'fifteen', 'fiften', 'fifty'],
            correctAnswer: 'fifteen',
            skill: Skill.vocabulary,
          ),
          Exercise(
            id: 'a1_u2_ex2',
            type: ExerciseType.fillInTheBlank,
            question: 'Complete: "I am 25 _____ old."',
            options: ['years', 'year', 'age', 'old'],
            correctAnswer: 'years',
            skill: Skill.grammar,
          ),
          Exercise(
            id: 'a1_u2_ex3',
            type: ExerciseType.multipleChoice,
            question: 'What is the correct question?\n"_____ are you?"',
            options: ['How old', 'What age', 'How age', 'What old'],
            correctAnswer: 'How old',
            skill: Skill.grammar,
          ),
        ],
        estimatedMinutes: 25,
      ),
      Lesson(
        id: 'a1_u3',
        title: 'Family Members',
        description: 'Learn vocabulary about family and relationships',
        level: Level.a1,
        unit: 3,
        objectives: [
          'Name family members in English',
          'Describe your family',
          'Use possessive adjectives',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Mother',
            translation: 'Madre',
            pronunciation: '/ˈmʌðər/',
            partOfSpeech: 'noun',
            examples: [
              'My mother is a teacher.',
              'Her mother is very kind.',
            ],
          ),
          VocabularyItem(
            word: 'Father',
            translation: 'Padre',
            pronunciation: '/ˈfɑːðər/',
            partOfSpeech: 'noun',
            examples: [
              'My father works in a bank.',
              'His father is tall.',
            ],
          ),
          VocabularyItem(
            word: 'Sister',
            translation: 'Hermana',
            pronunciation: '/ˈsɪstər/',
            partOfSpeech: 'noun',
            examples: [
              'I have one sister.',
              'My sister is younger than me.',
            ],
          ),
          VocabularyItem(
            word: 'Brother',
            translation: 'Hermano',
            pronunciation: '/ˈbrʌðər/',
            partOfSpeech: 'noun',
            examples: [
              'He has two brothers.',
              'My brother plays football.',
            ],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Possessive Adjectives',
            explanation: 'Used to show ownership or relationship',
            examples: [
              'My name is John.',
              'Your family is big.',
              'His/Her brother is nice.',
              'Our mother is a doctor.',
              'Their house is beautiful.',
            ],
            rules: [
              'my - mi/mis',
              'your - tu/tus',
              'his - su/sus (de él)',
              'her - su/sus (de ella)',
              'its - su/sus (de cosa)',
              'our - nuestro/a/os/as',
              'their - su/sus (de ellos)',
            ],
            tip: 'Possessive adjectives don\'t change with plural nouns!',
          ),
        ],
        exercises: [
          Exercise(
            id: 'a1_u3_ex1',
            type: ExerciseType.multipleChoice,
            question: 'Complete: "_____ mother is a teacher."',
            options: ['My', 'I', 'Me', 'Mine'],
            correctAnswer: 'My',
            skill: Skill.grammar,
          ),
          Exercise(
            id: 'a1_u3_ex2',
            type: ExerciseType.fillInTheBlank,
            question: 'What is the male parent called?',
            options: ['father', 'brother', 'uncle', 'grandfather'],
            correctAnswer: 'father',
            skill: Skill.vocabulary,
          ),
        ],
        estimatedMinutes: 30,
      ),
    ];
  }

  static List<Lesson> getA2Lessons() {
    return [
      Lesson(
        id: 'a2_u1',
        title: 'Daily Routines',
        description: 'Learn to talk about daily activities and habits',
        level: Level.a2,
        unit: 1,
        objectives: [
          'Describe daily routines',
          'Use present simple for habits',
          'Tell the time',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Wake up',
            translation: 'Despertar',
            pronunciation: '/weɪk ʌp/',
            partOfSpeech: 'phrasal verb',
            examples: [
              'I wake up at 7 o\'clock.',
              'She wakes up early every day.',
            ],
          ),
          VocabularyItem(
            word: 'Breakfast',
            translation: 'Desayuno',
            pronunciation: '/ˈbrekfəst/',
            partOfSpeech: 'noun',
            examples: [
              'I have breakfast at 8 AM.',
              'Breakfast is the most important meal.',
            ],
          ),
          VocabularyItem(
            word: 'Work',
            translation: 'Trabajar',
            pronunciation: '/wɜːrk/',
            partOfSpeech: 'verb/noun',
            examples: [
              'I work from 9 to 5.',
              'My work is interesting.',
            ],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Present Simple - Habits and Routines',
            explanation: 'Used for regular actions and habits',
            examples: [
              'I work every day.',
              'She goes to school at 8 AM.',
              'They don\'t eat meat.',
              'Do you like coffee?',
            ],
            rules: [
              'Add -s/-es for he/she/it',
              'Use do/does for questions',
              'Use don\'t/doesn\'t for negatives',
            ],
          ),
        ],
        exercises: [
          Exercise(
            id: 'a2_u1_ex1',
            type: ExerciseType.multipleChoice,
            question: 'She _____ to work every day.',
            options: ['go', 'goes', 'going', 'to go'],
            correctAnswer: 'goes',
            explanation: 'Add -es for third person singular',
            skill: Skill.grammar,
          ),
        ],
        estimatedMinutes: 35,
      ),
    ];
  }

  static List<Lesson> getB1Lessons() {
    return [
      Lesson(
        id: 'b1_u1',
        title: 'Past Experiences',
        description: 'Talk about past events and experiences',
        level: Level.b1,
        unit: 1,
        objectives: [
          'Use past simple correctly',
          'Use present perfect for experiences',
          'Distinguish between past simple and present perfect',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Experience',
            translation: 'Experiencia',
            pronunciation: '/ɪkˈspɪriəns/',
            partOfSpeech: 'noun',
            examples: [
              'I have experience in teaching.',
              'It was a great experience.',
            ],
          ),
          VocabularyItem(
            word: 'Travel',
            translation: 'Viajar',
            pronunciation: '/ˈtrævəl/',
            partOfSpeech: 'verb',
            examples: [
              'I have traveled to many countries.',
              'She travels for work.',
            ],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Present Perfect',
            explanation: 'Used for past actions with present relevance',
            examples: [
              'I have visited Paris.',
              'She has lived here for 5 years.',
              'Have you ever tried sushi?',
            ],
            rules: [
              'have/has + past participle',
              'Use for experiences without specific time',
              'Use with: ever, never, already, yet, for, since',
            ],
          ),
        ],
        exercises: [
          Exercise(
            id: 'b1_u1_ex1',
            type: ExerciseType.multipleChoice,
            question: 'I _____ never _____ to Japan.',
            options: [
              'have / been',
              'has / been',
              'have / went',
              'did / go',
            ],
            correctAnswer: 'have / been',
            skill: Skill.grammar,
          ),
        ],
        estimatedMinutes: 40,
      ),
    ];
  }

  static List<Lesson> getB2Lessons() {
    return [
      Lesson(
        id: 'b2_u1',
        title: 'Advanced Conditionals',
        description: 'Master complex conditional structures',
        level: Level.b2,
        unit: 1,
        objectives: [
          'Use mixed conditionals',
          'Express hypothetical situations',
          'Use third conditional correctly',
        ],
        vocabulary: [
          VocabularyItem(
            word: 'Regret',
            translation: 'Arrepentimiento',
            pronunciation: '/rɪˈɡret/',
            partOfSpeech: 'noun/verb',
            examples: [
              'I regret not studying harder.',
              'She has no regrets.',
            ],
          ),
        ],
        grammar: [
          GrammarPoint(
            title: 'Third Conditional',
            explanation: 'Talk about unreal past situations',
            examples: [
              'If I had studied, I would have passed.',
              'She would have come if she had known.',
            ],
            rules: [
              'If + past perfect, would have + past participle',
              'Used for imaginary past situations',
            ],
          ),
        ],
        exercises: [
          Exercise(
            id: 'b2_u1_ex1',
            type: ExerciseType.multipleChoice,
            question: 'If I _____ harder, I _____ the exam.',
            options: [
              'had studied / would have passed',
              'studied / would pass',
              'would study / had passed',
              'have studied / would pass',
            ],
            correctAnswer: 'had studied / would have passed',
            skill: Skill.grammar,
          ),
        ],
        estimatedMinutes: 45,
      ),
    ];
  }
}
