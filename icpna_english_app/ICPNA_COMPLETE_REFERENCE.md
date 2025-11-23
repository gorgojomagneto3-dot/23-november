# 📚 ICPNA COMPLETE REFERENCE - GUÍA COMPLETA
## Todos los Niveles Básicos (B01-B12) - World Link 3rd Edition

---

## 🎯 RESUMEN EJECUTIVO

Esta aplicación incluye el **currículo oficial completo del ICPNA** para niveles básicos B01-B12, basado en los libros World Link 3rd Edition de National Geographic Learning.

### Contenido Implementado:
✅ **B01-B02**: Completamente implementado (7+ lecciones)
⏳ **B03-B12**: Estructura lista para expansión

---

## 📖 ESTRUCTURA DEL PROGRAMA

### **Serie Roja (B01-B04) - World Link Basic**
- **Nivel MCER**: A1
- **Libro**: World Link Basic 1-4 (ISBN 978-1-337-29630-4 a 978-1-337-29633-5)
- **Enfoque**: Fundamentos del inglés

### **Serie Morada (B05-B08) - World Link 1-2**
- **Nivel MCER**: A2
- **Libro**: World Link 1-2 (ISBN 978-1-337-29634-2 a 978-1-337-29637-3)
- **Enfoque**: Consolidación elemental

### **Serie Azul (B09-B12) - World Link Basic 9-12**
- **Nivel MCER**: A2+
- **Libro**: World Link Basic 9-12 (ISBN 978-1-337-29638-0 a 978-1-337-29640-3)
- **Enfoque**: Preparación para intermedio

---

## 📱 CÓMO USAR ESTA GUÍA EN LA APP

### **Para Estudiantes:**
1. **Navega** por niveles desde A1 (B01-B04) hasta A2+ (B09-B12)
2. **Practica** con ejercicios interactivos de cada unidad
3. **Escucha** pronunciación con el botón de audio 🔊
4. **Revisa** tu progreso en la pestaña de estadísticas
5. **Completa** lecciones para desbloquear logros

### **Para Profesores:**
- Usa como referencia del currículo oficial
- Asigna lecciones específicas como práctica
- Complementa con material del libro físico
- Monitorea progreso de estudiantes

---

## 🎓 NIVELES IMPLEMENTADOS

### ✅ B01 - Basic One (COMPLETO)
**Unidades Disponibles:**
- Welcome Unit: Alfabeto, números, saludos
- Unit 1: Introductions - Presentaciones
- Unit 2: Countries - Países y nacionalidades
- Unit 3: Possessions - Objetos personales

**Gramática Cubierta:**
- Subject pronouns (I, you, he, she, it, we, they)
- Verb "be" (am, is, are)
- Yes/No questions
- Wh- questions (who, where)
- Singular/plural nouns
- This/that/these/those

**Vocabulario:** 50+ palabras
**Ejercicios:** 10+ interactivos

---

### ✅ B02 - Basic Two (EN DESARROLLO)
**Unidades Disponibles:**
- Unit 4: Activities - Present continuous

**Gramática Cubierta:**
- Present continuous tense
- Count/non-count nouns (próximamente)
- There is/there are (próximamente)

**Vocabulario:** 20+ palabras
**Ejercicios:** 2+ interactivos

---

### ⏳ B03-B12 - En Expansión
**Estado**: Estructura lista, contenido en desarrollo
**Archivos**: `lib/data/icpna_full_curriculum.dart`

Para agregar contenido, edita el archivo y añade lecciones siguiendo el patrón de B01-B02.

---

## 💡 CARACTERÍSTICAS DE LA APP

### **Funcionalidades Actuales:**
✅ Navegación por niveles (A1, A2, B1, B2)
✅ Lecciones organizadas por unidad
✅ Vocabulario con pronunciación (TTS)
✅ Ejercicios interactivos (3 tipos)
✅ Sistema de progreso y estadísticas
✅ Modo offline completo
✅ Tema claro/oscuro
✅ Recordatorios diarios

### **Sistema de Ejercicios:**
1. **Multiple Choice**: Selección de respuesta correcta
2. **Fill in the Blank**: Completar espacios
3. **True/False**: Verdadero o falso

### **Sistema de Progreso:**
- ⭐ Puntos por ejercicio (10 pts cada uno)
- 🔥 Racha de estudio diaria
- 📊 Estadísticas por habilidad
- 🏆 Logros desbloqueables
- 📈 Gráficos de avance

---

## 📚 TEMAS Y VOCABULARIO POR NIVEL

### **B01-B04 (Serie Roja):**
| Unidad | Tema | Vocabulario Clave |
|--------|------|-------------------|
| Welcome | Saludos básicos | Hello, thank you, please |
| Unit 1 | Presentaciones | Name, student, teacher |
| Unit 2 | Países | Country, city, American, Peruvian |
| Unit 3 | Posesiones | Book, pen, phone, bag |
| Unit 4 | Actividades | Study, work, relax, play |
| Unit 5 | Comida | Breakfast, lunch, dinner, food |
| Unit 6 | Familia | Mother, father, sister, brother |
| Unit 7 | Rutinas | Morning, afternoon, evening, time |

### **B05-B08 (Serie Morada):**
| Unidad | Tema | Gramática Principal |
|--------|------|---------------------|
| Unit 1 | Descripción de personas | Adjectives, frequency adverbs |
| Unit 2 | Trabajos del mundo | Simple present extended |
| Unit 3 | Casas y apartamentos | Comparatives introduction |
| Unit 4 | Describir personas | Comparative/superlative |
| Unit 5 | Preferencias de comida | Would like, like + -ing |
| Unit 6 | Tiempo libre | Gerunds, making invitations |
| Unit 7 | Eventos pasados | Simple past regular |
| Unit 8 | Experiencias pasadas | Simple past irregular |

### **B09-B12 (Serie Azul):**
| Unidad | Tema | Gramática Principal |
|--------|------|---------------------|
| Unit 1 | Comunicación | Present perfect intro |
| Unit 2 | Experiencias | Already, yet, just, for/since |
| Unit 3 | Logros | Present perfect vs simple past |
| Unit 4 | Compras y dinero | Too/enough, quantifiers |
| Unit 5 | Restaurantes | Present perfect con comida |
| Unit 6 | Entretenimiento | Preferences, recommendations |
| Unit 7 | Hacer peticiones | Could/can, polite language |
| Unit 8 | Disculpas | Past continuous |
| Unit 9 | Describir lugares | Have been to |
| Unit 10 | Predicciones | Will, might/may |
| Unit 11 | Habilidades | Can/could/be able to |
| Unit 12 | Revisión integral | All tenses |

---

## 🔧 GUÍA TÉCNICA PARA DESARROLLADORES

### **Estructura de Archivos:**

```
lib/
├── data/
│   └── icpna_full_curriculum.dart    ← ICPNA B01-B12 contenido
├── models/
│   ├── lesson.dart                    ← Modelo de lección
│   └── user_progress.dart             ← Modelo de progreso
├── services/
│   ├── icpna_content_service.dart     ← Servicio de contenido
│   ├── database_service.dart          ← Base de datos Hive
│   └── notification_service.dart      ← Notificaciones
└── screens/
    ├── lessons_screen.dart            ← Lista de lecciones
    ├── lesson_detail_screen.dart      ← Detalle de lección
    └── exercise_screen.dart           ← Ejercicios interactivos
```

### **Agregar Nuevas Lecciones:**

1. **Abre** `lib/data/icpna_full_curriculum.dart`
2. **Localiza** el método del nivel (ej: `getB03Lessons()`)
3. **Agrega** una nueva lección siguiendo este patrón:

```dart
Lesson(
  id: 'b03_unit7',                    // ID único
  title: 'Unit 7: Daily Activities',  // Título
  level: Level.a1,                     // Nivel MCER
  unit: 7,                             // Número de unidad
  description: 'Telling time and daily routines',
  objectives: [
    'Tell the time',
    'Talk about daily routines',
    // ...más objetivos
  ],
  vocabulary: [
    VocabularyItem(
      word: 'Morning',
      translation: 'Mañana',
      pronunciation: 'ˈmɔrnɪŋ',
      exampleSentence: 'Good morning!',
      imageUrl: '',                    // Opcional
    ),
    // ...más vocabulario
  ],
  grammarPoints: [
    GrammarPoint(
      title: 'Telling Time',
      explanation: 'What time is it? It\'s 3 o\'clock.',
      examples: [
        'It\'s five o\'clock.',
        'It\'s half past two.',
      ],
    ),
    // ...más gramática
  ],
  exercises: [
    Exercise(
      id: 'b03_u7_ex1',
      type: ExerciseType.multipleChoice,
      question: 'It\'s 3:00. It\'s three _____.',
      options: ['o\'clock', 'clock', 'time', 'hour'],
      correctAnswer: 'o\'clock',
      explanation: 'We use "o\'clock" for exact hours.',
      skill: Skill.grammar,
    ),
    // ...más ejercicios
  ],
  estimatedDuration: 120,              // minutos
),
```

4. **Guarda** el archivo
5. **Ejecuta** `flutter pub run build_runner build` (si es necesario)
6. **Hot reload** la app (presiona 'r' en la terminal)

---

## 📊 PROGRESIÓN GRAMATICAL COMPLETA

### **Tiempos Verbales por Serie:**

#### **Serie Roja (B01-B04):**
```
✓ Verb "be" (present) - am, is, are
✓ Simple present - I work, she works
✓ Present continuous - I am working
✓ Can/can't - ability
```

#### **Serie Morada (B05-B08):**
```
✓ Simple present (mastery)
✓ Comparatives - bigger than, more interesting
✓ Superlatives - the biggest, the most interesting
✓ Like/love/hate + -ing
✓ Simple past - I worked, I went
✓ Was/were
✓ Going to + will - future
✓ Should - advice
```

#### **Serie Azul (B09-B12):**
```
✓ Present perfect - I have worked
✓ Ever/never, already/yet, just
✓ For/since
✓ Present perfect vs simple past
✓ Past continuous - I was working
✓ Too/enough
✓ Might/may - possibility
✓ Gerunds and infinitives
✓ Future time clauses
```

---

## 🎯 OBJETIVOS DE APRENDIZAJE

### **Al completar B01-B04, el estudiante puede:**
- ✅ Presentarse y saludar
- ✅ Dar información personal básica
- ✅ Describir personas, lugares y objetos
- ✅ Hablar sobre rutinas diarias
- ✅ Expresar gustos básicos
- ✅ Hacer preguntas simples

### **Al completar B05-B08, el estudiante puede:**
- ✅ Narrar eventos pasados
- ✅ Hacer comparaciones
- ✅ Expresar planes futuros
- ✅ Dar consejos
- ✅ Describir con detalle
- ✅ Mantener conversaciones familiares

### **Al completar B09-B12, el estudiante puede:**
- ✅ Hablar sobre experiencias de vida
- ✅ Expresar probabilidad
- ✅ Hacer predicciones
- ✅ Usar lenguaje formal/informal
- ✅ Disculparse apropiadamente
- ✅ Comunicarse con fluidez cotidiana

---

## 💾 BASE DE DATOS Y PROGRESO

### **Datos Almacenados:**
- ✅ Lecciones completadas
- ✅ Puntuación de ejercicios
- ✅ Tiempo de estudio
- ✅ Racha diaria
- ✅ Logros desbloqueados
- ✅ Progreso por habilidad

### **Tecnología:**
- **Hive** - Base de datos NoSQL offline
- **Sincronización** - Automática en segundo plano
- **Privacidad** - Datos solo en tu dispositivo

---

## 🎨 INTERFAZ DE USUARIO

### **Pantallas Principales:**

1. **Home** - Dashboard con estadísticas
2. **Lessons** - Lista de lecciones por nivel
3. **Lesson Detail** - Contenido de la lección
4. **Exercises** - Ejercicios interactivos
5. **Vocabulary** - Explorador de vocabulario
6. **Progress** - Gráficos y estadísticas
7. **Settings** - Configuración

### **Tema:**
- 🌞 Modo claro
- 🌙 Modo oscuro
- 🎨 Material Design 3
- 📱 Responsive design

---

## 📞 SOPORTE Y RECURSOS

### **Recursos Adicionales:**
- 📖 Libros World Link (físicos)
- 💻 MyWorldLink Online
- 🌐 www.icpna.edu.pe
- 📚 Biblioteca ICPNA

### **Mejoras Futuras:**
- 🎤 Reconocimiento de voz
- 👥 Modo multiplayer
- 🌐 Sincronización en la nube
- 📹 Videos de National Geographic
- 🎮 Gamificación extendida

---

## ✅ CHECKLIST DE IMPLEMENTACIÓN

### **B01 - Basic One:**
- ✅ Welcome Unit
- ✅ Unit 1: Introductions
- ✅ Unit 2: Countries
- ✅ Unit 3: Possessions

### **B02 - Basic Two:**
- ✅ Unit 4: Activities
- ⏳ Unit 5: Food
- ⏳ Unit 6: Relationships

### **B03-B12:**
- ⏳ Estructura preparada
- ⏳ Contenido en desarrollo

---

## 🚀 ROADMAP DE DESARROLLO

### **Fase 1: Fundamentos (COMPLETO)**
- ✅ Estructura de la app
- ✅ Sistema de navegación
- ✅ Base de datos offline
- ✅ Sistema de ejercicios
- ✅ Progreso y estadísticas

### **Fase 2: Contenido B01-B04 (EN PROGRESO)**
- ✅ B01 completo (4 unidades)
- ⏳ B02 en desarrollo (1/3 unidades)
- ⏳ B03 pendiente
- ⏳ B04 pendiente

### **Fase 3: Contenido B05-B08 (PLANEADO)**
- ⏳ Serie Morada
- ⏳ 8 unidades adicionales
- ⏳ Gramática intermedia

### **Fase 4: Contenido B09-B12 (PLANEADO)**
- ⏳ Serie Azul
- ⏳ 12 unidades finales
- ⏳ Preparación para intermedio

### **Fase 5: Características Avanzadas (FUTURO)**
- ⏳ Reconocimiento de voz
- ⏳ Videos integrados
- ⏳ Sincronización cloud
- ⏳ Modo social

---

## 📖 GLOSARIO TÉCNICO

**Lesson** - Lección completa con objetivos, vocabulario, gramática y ejercicios
**Exercise** - Ejercicio interactivo individual
**Skill** - Habilidad (Grammar, Vocabulary, Reading, Writing, Listening, Speaking)
**Level** - Nivel MCER (A1, A2, B1, B2)
**Unit** - Unidad dentro de un nivel
**Progress** - Progreso del usuario
**Achievement** - Logro desbloqueable
**TTS** - Text-to-Speech (conversión texto a voz)

---

## 📊 ESTADÍSTICAS DEL CONTENIDO

### **Contenido Actual:**
- **Niveles**: 4 (A1, A2, B1, B2)
- **Lecciones**: 10+ (6 oficiales ICPNA + 4 demo)
- **Ejercicios**: 35+
- **Vocabulario**: 150+ palabras
- **Puntos de gramática**: 30+

### **Objetivo Final (B01-B12):**
- **Lecciones**: 100+
- **Ejercicios**: 500+
- **Vocabulario**: 2000+ palabras
- **Puntos de gramática**: 120+

---

## 🎓 CERTIFICACIÓN

**Al completar todos los niveles, el estudiante estará preparado para:**
- 📝 TOEFL ITP
- 📝 Cambridge KET/PET
- 📝 IELTS (nivel básico)
- 🎓 Nivel Intermedio del ICPNA

---

## 🌟 CRÉDITOS

**Contenido Basado En:**
- World Link 3rd Edition
- National Geographic Learning
- Cengage Learning
- ICPNA Perú

**Desarrollado Con:**
- Flutter 3.24+
- Dart 3.5+
- Hive Database
- Material Design 3

---

## 📝 NOTAS FINALES

Esta aplicación es un **complemento educativo** del programa oficial ICPNA. Para la experiencia completa:

1. ✅ Usa esta app para **práctica adicional**
2. ✅ Asiste a **clases presenciales**
3. ✅ Completa **tareas del libro físico**
4. ✅ Usa **MyWorldLink Online**
5. ✅ Practica con **compañeros**

**¡Éxito en tu aprendizaje del inglés!** 🚀📚🌟

---

*Última actualización: Noviembre 2025*
*Versión: 1.0 - ICPNA Complete Reference*
