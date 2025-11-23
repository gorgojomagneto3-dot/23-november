# ⚡ Inicio Rápido - ICPNA English Learning App

## ⚠️ PRIMERO: ¿Tienes Flutter Instalado?

### ❌ Si ves este error:
```
flutter: The term 'flutter' is not recognized...
```

**👉 NECESITAS INSTALAR FLUTTER PRIMERO**

Lee estas guías en orden:
1. **START_HERE.md** - Solución rápida
2. **DOWNLOAD_LINKS.md** - Enlaces de descarga
3. **INSTALL_FLUTTER.md** - Guía completa de instalación

**Tiempo de instalación**: ~1 hora la primera vez

---

## ✅ Si Ya Tienes Flutter Instalado

Verifica con:
```powershell
flutter --version
```

Si ves la versión, ¡continúa! 👇

---

## 🎯 Pasos para Ejecutar la App (5 minutos)

### Opción 1: Script Automático (Recomendado)

Abre PowerShell en el directorio del proyecto y ejecuta:

```powershell
.\setup.ps1
```

Este script automáticamente:
- ✅ Verifica Flutter
- ✅ Instala dependencias
- ✅ Genera adaptadores Hive
- ✅ Crea directorios necesarios

### Opción 2: Manual

```powershell
# 1. Instalar dependencias
flutter pub get

# 2. Generar código (MUY IMPORTANTE)
flutter pub run build_runner build --delete-conflicting-outputs

# 3. Ejecutar app
flutter run
```

## ⚠️ IMPORTANTE: Generar Adaptadores Hive

**La app NO compilará hasta que ejecutes el generador de código.**

Esto es necesario porque usamos Hive para almacenamiento local y requiere generar adaptadores.

```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

### ¿Qué hace este comando?

1. Lee las anotaciones `@HiveType` y `@HiveField` en los modelos
2. Genera archivos `*.g.dart` con los adaptadores
3. Estos archivos permiten que Hive serialice/deserialice objetos

### Después de generar, descomenta en `main.dart`:

```dart
// Busca estas líneas en main.dart y descoméntalas:
Hive.registerAdapter(LessonAdapter());
Hive.registerAdapter(LevelAdapter());
// ... etc
```

## 🚀 Ejecutar la App

### Verificar dispositivos disponibles

```powershell
flutter devices
```

### Ejecutar en dispositivo específico

```powershell
# Android
flutter run -d android

# Emulador
flutter run -d emulator-5554

# Chrome (web)
flutter run -d chrome
```

### Ejecutar en modo release (más rápido)

```powershell
flutter run --release
```

## 📱 Generar APK para Instalar

```powershell
# APK para distribución
flutter build apk --release

# El APK estará en:
# build/app/outputs/flutter-apk/app-release.apk
```

## 🔧 Solución Rápida de Problemas

### ❌ Error: "No adapter registered"
**Solución**: Ejecuta el generador de código
```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

### ❌ Error: "Undefined name 'LessonAdapter'"
**Solución**: Descomenta las líneas de registro en `main.dart`

### ❌ Error: "flutter: command not found"
**Solución**: Instala Flutter desde https://flutter.dev

### ❌ La app está lenta en debug
**Solución**: Ejecuta en modo release
```powershell
flutter run --release
```

## 📋 Checklist de Primera Ejecución

- [ ] Flutter instalado (`flutter --version`)
- [ ] Dependencias instaladas (`flutter pub get`)
- [ ] Código generado (`build_runner build`)
- [ ] Adaptadores descomentados en `main.dart`
- [ ] Dispositivo/emulador conectado (`flutter devices`)
- [ ] App ejecutándose (`flutter run`)

## 🎓 Usar la App por Primera Vez

1. **Pantalla Principal**: Verás tu progreso (0% al inicio)
2. **Tab "Lecciones"**: Navega por los niveles A1, A2, B1, B2
3. **Selecciona A1**: Empieza con el nivel básico
4. **Primera Lección**: "Greetings and Introductions"
5. **Estudia**: Revisa vocabulario y gramática
6. **Ejercicios**: Completa los ejercicios (necesitas 70%+)
7. **Progreso**: Revisa tus estadísticas

## 💡 Tips de Desarrollo

### Hot Reload (R)
Presiona `R` en la terminal para ver cambios sin reiniciar

### Hot Restart (Shift+R)
Presiona `Shift+R` para reiniciar la app completamente

### Logs en tiempo real
```powershell
flutter logs
```

### Analizar código
```powershell
flutter analyze
```

## 📊 Contenido Incluido

- ✅ **3 lecciones en A1**: Greetings, Numbers, Family
- ✅ **1 lección en A2**: Daily Routines
- ✅ **1 lección en B1**: Past Experiences
- ✅ **1 lección en B2**: Advanced Conditionals

Cada lección incluye:
- Vocabulario con pronunciación
- Puntos de gramática con ejemplos
- 3-4 ejercicios interactivos
- Sistema de puntuación

## 🎨 Características Completas

- 🌓 Tema claro/oscuro
- 🔥 Sistema de rachas
- 📊 Gráficos de progreso
- 🔔 Notificaciones programables
- 💾 Funciona offline
- 🔊 Text-to-Speech para pronunciación
- 📈 Estadísticas detalladas

## 📞 ¿Necesitas Ayuda?

1. Revisa `SETUP.md` para guía detallada
2. Consulta `README.md` para documentación completa
3. Verifica que completaste el checklist arriba

---

**¡Todo listo! Ahora ejecuta `.\setup.ps1` o los comandos manuales y disfruta aprendiendo inglés!** 🎉
