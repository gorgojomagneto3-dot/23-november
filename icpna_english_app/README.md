# ICPNA English Learning App

Una aplicación Flutter completa para aprender inglés enfocada en el programa ICPNA (Instituto Cultural Peruano Norteamericano).

## 📱 Características

### Funcionalidades Principales
- ✅ **Lecciones Estructuradas**: Contenido organizado por niveles (A1, A2, B1, B2)
- 📚 **Vocabulario Interactivo**: Palabras con pronunciación, ejemplos y traducción
- 📝 **Ejercicios de Gramática**: Práctica interactiva con retroalimentación inmediata
- 💬 **Práctica de Conversación**: Diálogos y ejercicios de speaking
- 🎯 **Tests de Evaluación**: Evaluaciones por unidad con sistema de puntuación
- 📊 **Sistema de Progreso**: Seguimiento detallado de tu aprendizaje
- 🔥 **Racha de Estudio**: Mantén tu motivación con días consecutivos
- 🔔 **Recordatorios Diarios**: Notificaciones personalizables
- 📱 **Modo Offline**: Estudia sin conexión a internet

### Características Técnicas
- 🎨 **Interfaz Moderna**: Diseño limpio y fácil de usar
- 🌓 **Tema Claro/Oscuro**: Cambio dinámico de temas
- 💾 **Almacenamiento Local**: Hive para datos persistentes
- 🔊 **Text-to-Speech**: Pronunciación de vocabulario
- 📈 **Estadísticas Visuales**: Gráficos de progreso
- ⚡ **Alta Performance**: Optimizado para Android e iOS

## 🎓 Niveles de Aprendizaje

### A1 - Beginner
- Saludos e introducciones
- Números y edad
- Familia y relaciones
- Presente simple básico

### A2 - Elementary
- Rutinas diarias
- Actividades de ocio
- Pasado simple
- Comparativos

### B1 - Intermediate
- Experiencias pasadas
- Presente perfecto
- Expresar opiniones
- Condicionales

### B2 - Upper Intermediate
- Condicionales avanzados
- Voz pasiva
- Reported speech
- Expresiones idiomáticas

## 🚀 Instalación

### ⚠️ IMPORTANTE: Flutter Requerido

Esta es una aplicación Flutter. **Necesitas tener Flutter instalado** antes de continuar.

#### ¿No tienes Flutter instalado?

**👉 Lee la guía completa**: [`INSTALL_FLUTTER.md`](INSTALL_FLUTTER.md)

**Resumen rápido**:
1. Descarga Flutter: https://docs.flutter.dev/get-started/install/windows
2. Extrae en `C:\src\flutter`
3. Agrega `C:\src\flutter\bin` al PATH
4. Reinicia PowerShell
5. Ejecuta `flutter --version` para verificar

### Requisitos Previos
- ✅ Flutter SDK (3.0.0 o superior) - [Guía de instalación](INSTALL_FLUTTER.md)
- ✅ Dart SDK (incluido con Flutter)
- ✅ Android Studio / Xcode (para desarrollo móvil)
- ✅ Un dispositivo Android o emulador

### Pasos de Instalación

#### Opción 1: Script Automático (Recomendado)

```powershell
cd "c:\Users\dpovi\Desktop\23 november\icpna_english_app"
.\setup.ps1
```

#### Opción 2: Manual

1. **Verifica Flutter instalado**
```powershell
flutter --version
flutter doctor
```

2. **Instala las dependencias**
```powershell
flutter pub get
```

3. **Genera los archivos de Hive (CRÍTICO)**
```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Descomenta adaptadores en `lib/main.dart`**
Busca y descomenta estas líneas:
```dart
Hive.registerAdapter(LessonAdapter());
Hive.registerAdapter(LevelAdapter());
// ... todas las líneas
```

5. **Ejecuta la aplicación**
```powershell
flutter run
```

## 📦 Dependencias Principales

```yaml
# Almacenamiento Local
hive: ^2.2.3
hive_flutter: ^1.1.0
sqflite: ^2.3.0
shared_preferences: ^2.2.2

# Audio y TTS
flutter_tts: ^3.8.3
audioplayers: ^5.2.1

# UI Components
google_fonts: ^6.1.0
fl_chart: ^0.65.0
percent_indicator: ^4.2.3

# Notificaciones
flutter_local_notifications: ^16.3.0
timezone: ^0.9.2
```

## 📂 Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada
├── models/                   # Modelos de datos
│   ├── lesson.dart
│   └── user_progress.dart
├── screens/                  # Pantallas de la app
│   ├── home_screen.dart
│   ├── lessons_screen.dart
│   ├── lesson_detail_screen.dart
│   ├── exercise_screen.dart
│   ├── vocabulary_screen.dart
│   ├── progress_screen.dart
│   └── settings_screen.dart
├── services/                 # Servicios y lógica de negocio
│   ├── database_service.dart
│   ├── notification_service.dart
│   └── icpna_content_service.dart
└── theme/                    # Temas y estilos
    └── app_theme.dart
```

## 🎯 Uso de la Aplicación

### 1. Inicio
- Al abrir la app, verás tu progreso general
- Estadísticas de racha, puntos y tiempo de estudio
- Acciones rápidas para continuar aprendiendo

### 2. Lecciones
- Navega por los tabs A1, A2, B1, B2
- Selecciona una lección para estudiar
- Revisa vocabulario y gramática
- Completa los ejercicios

### 3. Ejercicios
- Responde preguntas de múltiple opción
- Completa espacios en blanco
- Verdadero/Falso
- Obtén retroalimentación inmediata

### 4. Progreso
- Visualiza tu progreso general
- Revisa estadísticas por habilidad
- Consulta tu racha de estudio
- Desbloquea logros

### 5. Configuración
- Activa/desactiva tema oscuro
- Configura recordatorios diarios
- Ajusta preferencias

## 🔧 Configuración Adicional

### Notificaciones (Android)

Agrega en `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
```

### Text-to-Speech

Los permisos necesarios ya están configurados. El TTS funciona de manera nativa en Android e iOS.

## 🌟 Características Destacadas

### Sistema de Progreso Inteligente
- Seguimiento automático de lecciones completadas
- Cálculo de racha basado en días consecutivos
- Puntuación por ejercicios completados
- Estadísticas detalladas por habilidad

### Modo Offline Completo
- Todo el contenido se almacena localmente
- No requiere conexión a internet
- Sincronización automática de progreso

### Ejercicios Interactivos
- Múltiples tipos de ejercicios
- Retroalimentación inmediata
- Explicaciones detalladas
- Sistema de puntuación

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:
1. Fork el proyecto
2. Crea una rama para tu feature
3. Commit tus cambios
4. Push a la rama
5. Abre un Pull Request

## 📝 Licencia

Este proyecto es de uso educativo y personal. Gratuito y sin pagos.

## 👥 Autor

Desarrollado para apoyar el aprendizaje del inglés siguiendo el programa académico del ICPNA.

## 🐛 Reporte de Bugs

Si encuentras algún bug o tienes sugerencias, por favor abre un issue en el repositorio.

## 📞 Soporte

Para preguntas o soporte, contacta al desarrollador.

---

¡Buena suerte en tu viaje de aprendizaje del inglés! 🎓✨
