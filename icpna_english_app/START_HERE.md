# ⚠️ Solución Rápida - Flutter No Instalado

## Tu Problema Actual

```
❌ Flutter no está instalado o no está en el PATH
```

## ✅ Solución en 3 Pasos

### Paso 1: Instalar Flutter (30-45 minutos)

#### Descarga Flutter
1. Ve a: https://docs.flutter.dev/get-started/install/windows
2. Descarga el archivo ZIP
3. Extrae en `C:\src\flutter` (crear la carpeta si no existe)

#### Agrega Flutter al PATH
1. Presiona `Windows + R`
2. Escribe: `sysdm.cpl`
3. Ve a "Opciones avanzadas" → "Variables de entorno"
4. En "Variables del sistema", edita "Path"
5. Agrega: `C:\src\flutter\bin`
6. Haz clic en "Aceptar"
7. **Cierra y abre PowerShell de nuevo**

#### Verifica
```powershell
flutter --version
```

Si ves la versión de Flutter, ¡está instalado! ✅

---

### Paso 2: Instalar Android Studio (20-30 minutos)

1. Descarga: https://developer.android.com/studio
2. Instala normalmente
3. Abre Android Studio
4. Ve a `File` → `Settings` → `Appearance & Behavior` → `System Settings` → `Android SDK`
5. Instala:
   - ✅ Android SDK Platform (API 34)
   - ✅ Android SDK Command-line Tools
   - ✅ Android SDK Build-Tools

6. Acepta licencias:
```powershell
flutter doctor --android-licenses
```
(Presiona `y` para todo)

---

### Paso 3: Configurar App ICPNA (5 minutos)

```powershell
# 1. Navega al proyecto
cd "c:\Users\dpovi\Desktop\23 november\icpna_english_app"

# 2. Instala dependencias
flutter pub get

# 3. Genera código (IMPORTANTE)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Abre lib\main.dart y descomenta estas líneas:
# Hive.registerAdapter(LessonAdapter());
# Hive.registerAdapter(LevelAdapter());
# ... etc (hay ~10 líneas comentadas)

# 5. Conecta un dispositivo o inicia emulador
flutter devices

# 6. Ejecuta la app
flutter run
```

---

## 📱 Si No Tienes Dispositivo Android

### Opción A: Crear Emulador

```powershell
# Ver emuladores disponibles
flutter emulators

# Crear uno nuevo
flutter emulators --create

# Iniciarlo
flutter emulators --launch <nombre>
```

### Opción B: Usar tu teléfono

1. Conecta tu Android por USB
2. En el teléfono:
   - Ve a Configuración → Acerca del teléfono
   - Toca "Número de compilación" 7 veces
   - Vuelve y entra a "Opciones de desarrollador"
   - Activa "Depuración USB"
3. Verifica conexión:
```powershell
flutter devices
```

---

## 🚀 Alternativa Rápida: Android Studio con Plugin

Si prefieres una instalación más guiada:

1. **Instala solo Android Studio** primero
2. **Abre Android Studio**
3. **Instala el plugin de Flutter**:
   - `File` → `Settings` → `Plugins`
   - Busca "Flutter"
   - Instala (esto instalará Flutter automáticamente)
4. **Abre el proyecto**:
   - `File` → `Open`
   - Selecciona la carpeta `icpna_english_app`
5. **Android Studio te guiará** en configurar todo lo demás

---

## ⏱️ Tiempo Total Estimado

- Instalar Flutter: **30-45 minutos**
- Instalar Android Studio: **20-30 minutos**
- Configurar app: **5 minutos**
- Primera compilación: **5-10 minutos**

**TOTAL: ~1 hora** (la primera vez)

---

## 📚 Recursos Útiles

- **Guía completa de instalación**: Ver archivo `INSTALL_FLUTTER.md`
- **Inicio rápido de la app**: Ver archivo `QUICKSTART.md`
- **Documentación oficial**: https://docs.flutter.dev/
- **Video tutorial** (inglés): https://www.youtube.com/watch?v=Z6KZ3cTGBWw

---

## 💡 Tip Importante

Una vez instalado Flutter:
- ✅ Funciona para TODOS los proyectos Flutter
- ✅ Solo necesitas instalarlo UNA VEZ
- ✅ Puedes crear más apps sin reinstalar
- ✅ Puedes actualizar con `flutter upgrade`

---

## ❓ ¿Problemas Durante la Instalación?

### Error común: "cmdline-tools component is missing"
**Solución**: Abre Android Studio → Tools → SDK Manager → SDK Tools → marca "Android SDK Command-line Tools"

### Error: "Unable to locate Android SDK"
**Solución**:
```powershell
flutter config --android-sdk C:\Users\dpovi\AppData\Local\Android\Sdk
```

### PATH no funciona después de agregarlo
**Solución**: Reinicia tu computadora completamente

---

## ✅ Checklist Rápido

- [ ] Flutter descargado y extraído
- [ ] Flutter agregado al PATH
- [ ] PowerShell reiniciado
- [ ] `flutter --version` funciona ✅
- [ ] Android Studio instalado
- [ ] SDK de Android configurado
- [ ] Licencias aceptadas con `flutter doctor --android-licenses`
- [ ] Emulador o dispositivo conectado
- [ ] `flutter devices` muestra dispositivo
- [ ] Dependencias instaladas con `flutter pub get`
- [ ] Código generado con `build_runner`
- [ ] Adaptadores descomentados en `main.dart`
- [ ] App ejecutándose con `flutter run` ✅

---

**Una vez completado el checklist, tu app ICPNA funcionará perfectamente!** 🎉

Después de la instalación inicial, crear y ejecutar apps Flutter será muy rápido. ¡Vale la pena el tiempo invertido!
