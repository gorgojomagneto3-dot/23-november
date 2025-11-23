# ICPNA English Learning App - Setup Guide

## 🚀 Guía de Configuración Rápida

### 1. Instalar Dependencias

```powershell
# Navega al directorio del proyecto
cd "c:\Users\dpovi\Desktop\23 november\icpna_english_app"

# Instala las dependencias de Flutter
flutter pub get
```

### 2. Generar Archivos de Hive

Los modelos de Hive requieren generación de código:

```powershell
# Genera los adaptadores de Hive
flutter pub run build_runner build --delete-conflicting-outputs
```

**Nota importante**: Debido a que los adaptadores Hive necesitan ser generados, encontrarás algunos errores de compilación inicialmente. Estos se resolverán después de ejecutar el comando anterior.

### 3. Crear Directorios de Assets

```powershell
# Crea los directorios necesarios para assets
New-Item -ItemType Directory -Force -Path "assets\audio"
New-Item -ItemType Directory -Force -Path "assets\images"
New-Item -ItemType Directory -Force -Path "assets\data"
```

### 4. Ejecutar la Aplicación

```powershell
# Para Android
flutter run

# Para iOS (solo en macOS)
flutter run -d ios

# Para seleccionar un dispositivo específico
flutter devices
flutter run -d [device-id]
```

## 🔧 Solución de Problemas Comunes

### Error: "No se encuentran los adaptadores de Hive"

**Solución**: Ejecuta el generador de código:
```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

### Error: "Failed to load notification icon"

**Solución**: Este es un warning normal en desarrollo. La app funcionará correctamente.

### Error de permisos en Android

**Solución**: Asegúrate de que el archivo `AndroidManifest.xml` tiene todos los permisos necesarios (ya incluidos).

## 📱 Configuración Adicional

### Android

1. **Nivel mínimo de SDK**: API 21 (Android 5.0)
2. **SDK objetivo**: API 33 (Android 13)

Verifica en `android/app/build.gradle`:
```gradle
minSdkVersion 21
targetSdkVersion 33
```

### iOS

1. **Versión mínima**: iOS 12.0
2. **Permisos**: Text-to-Speech funciona automáticamente

## 🎯 Primer Uso

1. **Inicia la app**
2. **Explora las lecciones** en el tab "Lecciones"
3. **Selecciona un nivel** (A1, A2, B1, B2)
4. **Completa tu primera lección**
5. **Revisa tu progreso** en el tab "Progreso"

## 📊 Estructura de Datos

La app utiliza **Hive** para almacenamiento local:
- ✅ Funciona completamente offline
- ✅ Datos persistentes
- ✅ Alta performance

## 🎨 Personalización

### Cambiar Colores del Tema

Edita `lib/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF2196F3); // Azul
static const Color secondaryColor = Color(0xFF4CAF50); // Verde
```

### Agregar Más Lecciones

Edita `lib/services/icpna_content_service.dart` y agrega nuevas lecciones en los métodos correspondientes.

## 🔔 Configurar Notificaciones

Las notificaciones se pueden configurar desde:
1. Abre la app
2. Ve a "Configuración" (ícono de engranaje)
3. Activa "Recordatorios Diarios"
4. Selecciona la hora deseada

## 🧪 Testing

```powershell
# Ejecutar tests
flutter test

# Verificar análisis de código
flutter analyze
```

## 📦 Generar APK/IPA

### Android APK
```powershell
flutter build apk --release
```

El APK se generará en: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (para Google Play)
```powershell
flutter build appbundle --release
```

### iOS
```powershell
flutter build ios --release
```

## 🌟 Características Implementadas

- ✅ 4 niveles de aprendizaje (A1-B2)
- ✅ Lecciones estructuradas con contenido ICPNA
- ✅ Vocabulario con pronunciación TTS
- ✅ Ejercicios interactivos (opción múltiple, completar, V/F)
- ✅ Sistema de progreso con estadísticas
- ✅ Racha de estudio diaria
- ✅ Gráficos de progreso por habilidad
- ✅ Tema claro/oscuro
- ✅ Notificaciones programables
- ✅ Modo offline completo

## 📝 Próximos Pasos Sugeridos

1. **Agregar más contenido**: Expandir lecciones en cada nivel
2. **Audio files**: Agregar archivos de audio reales para listening
3. **Imágenes**: Agregar imágenes para vocabulario
4. **Tests finales**: Implementar tests de fin de nivel
5. **Certificados**: Sistema de certificados al completar niveles

## 💡 Tips de Desarrollo

- Usa **Hot Reload** (R) para ver cambios rápidamente
- Usa **Hot Restart** (Shift+R) para reiniciar la app
- Revisa logs con `flutter logs`
- Depura con breakpoints en VS Code

## 🤝 Contribuir

Si deseas agregar más contenido o mejorar la app:

1. Agrega nuevas lecciones en `icpna_content_service.dart`
2. Crea nuevos tipos de ejercicios en `exercise_screen.dart`
3. Mejora el UI en las pantallas correspondientes

---

¡Disfruta desarrollando y aprendiendo inglés! 🎓📱
