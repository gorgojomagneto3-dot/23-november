# 🔴 NOTAS IMPORTANTES - Leer Antes de Ejecutar

## ⚠️ PASO CRÍTICO: Generar Adaptadores de Hive

**LA APLICACIÓN NO COMPILARÁ** hasta que ejecutes este comando:

```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

### ¿Por qué es necesario?

La app usa **Hive** para almacenamiento local. Hive requiere "adaptadores" para convertir objetos Dart en datos que se puedan guardar.

Estos adaptadores se generan automáticamente a partir de las anotaciones `@HiveType` y `@HiveField` en los modelos.

### ¿Qué genera el comando?

Crea estos archivos:
- `lib/models/lesson.g.dart`
- `lib/models/user_progress.g.dart`

Estos contienen código como:
- `LessonAdapter`
- `LevelAdapter`
- `VocabularyItemAdapter`
- `UserProgressAdapter`
- etc.

---

## 📋 Checklist de Configuración

Ejecuta en orden:

```powershell
# 1. Navega al directorio
cd "c:\Users\dpovi\Desktop\23 november\icpna_english_app"

# 2. Instala dependencias
flutter pub get

# 3. Genera adaptadores (CRÍTICO)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Verifica que se crearon los .g.dart
ls lib/models/*.g.dart

# 5. Abre lib/main.dart y DESCOMENTA las líneas:
# Hive.registerAdapter(LessonAdapter());
# Hive.registerAdapter(LevelAdapter());
# ... etc (hay ~10 líneas)

# 6. Ejecuta la app
flutter run
```

---

## 🔧 Script Automático

Para automatizar todo, usa:

```powershell
.\setup.ps1
```

Este script:
- ✅ Verifica Flutter
- ✅ Limpia el proyecto
- ✅ Instala dependencias
- ✅ Genera adaptadores
- ✅ Crea directorios
- ✅ Ejecuta flutter doctor

---

## 🐛 Errores Comunes

### Error 1: "Undefined name 'LessonAdapter'"

**Causa**: No se generaron los adaptadores
**Solución**: 
```powershell
flutter pub run build_runner build --delete-conflicting-outputs
```

### Error 2: "Cannot find symbol LessonAdapter"

**Causa**: No descomentaste las líneas en main.dart
**Solución**: Abre `lib/main.dart` y descomenta:
```dart
Hive.registerAdapter(LessonAdapter());
Hive.registerAdapter(LevelAdapter());
// ... todas las líneas
```

### Error 3: "HiveError: Cannot read, unknown typeId"

**Causa**: Los adaptadores no están registrados
**Solución**: Verifica que descomentaste TODAS las líneas de registro en main.dart

### Error 4: Build takes too long

**Causa**: Normal en la primera vez
**Solución**: Espera, puede tomar 2-5 minutos

---

## 📱 Ejecutar en Dispositivo

### Android

1. Conecta tu dispositivo o inicia emulador
2. Verifica:
   ```powershell
   flutter devices
   ```
3. Ejecuta:
   ```powershell
   flutter run
   ```

### Modo Release (más rápido)

```powershell
flutter run --release
```

---

## 🏗️ Generar APK

Para instalar en otros dispositivos:

```powershell
flutter build apk --release
```

El APK estará en:
```
build/app/outputs/flutter-apk/app-release.apk
```

Tamaño aproximado: 25-35 MB

---

## 📂 Archivos Importantes

### NO Modificar (generados automáticamente):
- ❌ `*.g.dart`
- ❌ `*.freezed.dart`

### SI Modificar para agregar contenido:
- ✅ `lib/services/icpna_content_service.dart` (agregar lecciones)
- ✅ `lib/theme/app_theme.dart` (cambiar colores)
- ✅ `lib/screens/*.dart` (mejorar UI)

---

## 🎯 Primera Ejecución Exitosa

Cuando ejecutes `flutter run` exitosamente verás:

```
✓ Built build/app/outputs/flutter-apk/app-debug.apk.
Installing build/app/outputs/flutter-apk/app.apk...
Running Gradle task 'assembleDebug'...                                  
✓ Built build/app/outputs/flutter-apk/app-debug.apk (23.5MB).
```

La app se abrirá en tu dispositivo/emulador.

---

## 🧪 Verificar que Todo Funciona

1. ✅ La app abre sin crashes
2. ✅ Ves la pantalla de inicio con estadísticas
3. ✅ Tab "Lecciones" muestra A1, A2, B1, B2
4. ✅ Puedes abrir "Greetings and Introductions"
5. ✅ El botón 🔊 reproduce audio (TTS)
6. ✅ Los ejercicios funcionan
7. ✅ El progreso se guarda
8. ✅ Puedes cambiar entre tema claro/oscuro

---

## 💾 Almacenamiento de Datos

### Ubicación de la base de datos:

**Android**: 
```
/data/data/com.icpna.english.learning/files/
```

**iOS**: 
```
Library/Application Support/
```

### Archivos creados:
- `lessons.hive` - Lecciones
- `progress.hive` - Progreso del usuario
- `settings.hive` - Configuraciones

---

## 🔄 Si Algo Sale Mal

### Limpiar y Reiniciar:

```powershell
# Limpia todo
flutter clean

# Borra archivos generados
Remove-Item lib/**/*.g.dart

# Reinstala
flutter pub get

# Regenera
flutter pub run build_runner build --delete-conflicting-outputs

# Ejecuta
flutter run
```

---

## 📊 Rendimiento Esperado

### Debug Mode:
- Carga inicial: 2-3 segundos
- Navegación: Fluida
- Hot reload: < 1 segundo

### Release Mode:
- Carga inicial: < 1 segundo
- Navegación: Muy fluida
- Tamaño APK: 25-35 MB

---

## 🎓 Recursos Adicionales

- **Documentación Flutter**: https://flutter.dev/docs
- **Hive**: https://docs.hivedb.dev/
- **Material Design 3**: https://m3.material.io/

---

## ✅ Confirmación de Éxito

Cuando veas esto, todo está funcionando:

1. ✅ App instalada en dispositivo
2. ✅ Se abre sin errores
3. ✅ Puedes navegar entre pantallas
4. ✅ Los ejercicios funcionan
5. ✅ El progreso se guarda
6. ✅ Las notificaciones funcionan
7. ✅ El TTS pronuncia palabras

---

## 🎉 ¡Listo para Usar!

Una vez completados todos los pasos, la app está **100% funcional** y lista para:

- 📚 Estudiar lecciones
- ✍️ Hacer ejercicios
- 📊 Ver progreso
- 🔥 Mantener rachas
- 🎓 Aprender inglés

---

**¿Dudas? Revisa:**
- `QUICKSTART.md` - Inicio rápido
- `SETUP.md` - Guía detallada
- `USER_GUIDE.md` - Cómo usar la app
- `PROJECT_SUMMARY.md` - Resumen completo
