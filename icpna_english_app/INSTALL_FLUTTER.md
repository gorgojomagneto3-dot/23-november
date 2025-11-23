# 📥 Cómo Instalar Flutter en Windows

## ❌ Error Actual

```
flutter: The term 'flutter' is not recognized...
```

Esto significa que **Flutter no está instalado** o no está en el PATH del sistema.

---

## ✅ Solución: Instalar Flutter

### Opción 1: Instalación Rápida (Recomendada)

#### 1. Descargar Flutter

Ve a: https://docs.flutter.dev/get-started/install/windows

O descarga directamente:
- **Flutter SDK**: https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip

#### 2. Extraer el archivo

```powershell
# Extrae en C:\src\flutter (recomendado)
# O cualquier ubicación sin espacios ni caracteres especiales
```

**IMPORTANTE**: No extraigas en:
- ❌ `C:\Program Files\` (requiere permisos)
- ❌ Carpetas con espacios
- ❌ Carpetas con tildes o ñ

**RECOMENDADO**:
- ✅ `C:\src\flutter`
- ✅ `C:\flutter`
- ✅ `C:\dev\flutter`

#### 3. Agregar Flutter al PATH

**Método 1: Manual**

1. Presiona `Windows + R`
2. Escribe `sysdm.cpl` y presiona Enter
3. Ve a la pestaña "Opciones avanzadas"
4. Haz clic en "Variables de entorno"
5. En "Variables del sistema", busca "Path" y haz doble clic
6. Haz clic en "Nuevo"
7. Agrega: `C:\src\flutter\bin` (o donde hayas extraído Flutter)
8. Haz clic en "Aceptar" en todas las ventanas
9. **REINICIA PowerShell** (cierra y abre de nuevo)

**Método 2: PowerShell (Automático)**

```powershell
# Ejecuta como Administrador
$flutterPath = "C:\src\flutter\bin"
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";$flutterPath", "Machine")

# Reinicia PowerShell después
```

#### 4. Verificar Instalación

Cierra y abre PowerShell, luego ejecuta:

```powershell
flutter --version
```

Deberías ver algo como:
```
Flutter 3.16.0 • channel stable
Framework • revision db7ef5bf9f (3 weeks ago) • 2023-11-15 11:25:44 -0800
Engine • revision 74d16627b9
Tools • Dart 3.2.0 • DevTools 2.28.2
```

#### 5. Ejecutar Flutter Doctor

```powershell
flutter doctor
```

Este comando verifica tu instalación y te indica qué más necesitas instalar.

---

### Opción 2: Usar Git para Clonar Flutter

```powershell
# Si tienes Git instalado
cd C:\src
git clone https://github.com/flutter/flutter.git -b stable

# Agregar al PATH
$env:Path += ";C:\src\flutter\bin"

# Verificar
flutter --version
```

---

## 🔧 Configuración Adicional Necesaria

### 1. Android Studio (para Android)

1. Descarga: https://developer.android.com/studio
2. Instala Android Studio
3. Abre Android Studio
4. Ve a `Tools` → `SDK Manager`
5. Instala:
   - Android SDK Platform (API 34)
   - Android SDK Command-line Tools
   - Android SDK Build-Tools
   - Android Emulator

6. Configura Android en Flutter:
```powershell
flutter doctor --android-licenses
```
Acepta todas las licencias presionando `y`

### 2. Visual Studio (para Windows desktop - opcional)

Si quieres compilar para Windows:
1. Descarga Visual Studio Community: https://visualstudio.microsoft.com/
2. Durante instalación, selecciona:
   - "Desktop development with C++"

---

## 📱 Después de Instalar Flutter

### 1. Verificar Todo

```powershell
flutter doctor -v
```

Esto muestra el estado detallado de tu instalación.

### 2. Crear/Conectar Dispositivo

**Opción A: Emulador Android**
```powershell
# Listar emuladores disponibles
flutter emulators

# Crear nuevo emulador
flutter emulators --create

# Iniciar emulador
flutter emulators --launch <emulator_id>
```

**Opción B: Dispositivo Físico Android**
1. Conecta tu teléfono por USB
2. Activa "Opciones de desarrollador" en tu teléfono:
   - Ve a Configuración → Acerca del teléfono
   - Toca "Número de compilación" 7 veces
3. Activa "Depuración USB"
4. Verifica conexión:
```powershell
flutter devices
```

### 3. Configurar la App ICPNA

Una vez Flutter esté instalado y configurado:

```powershell
cd "c:\Users\dpovi\Desktop\23 november\icpna_english_app"

# Instalar dependencias
flutter pub get

# Generar código Hive
flutter pub run build_runner build --delete-conflicting-outputs

# Ejecutar app
flutter run
```

---

## 🐛 Solución de Problemas Comunes

### Error: "cmdline-tools component is missing"

**Solución**:
1. Abre Android Studio
2. Ve a `Tools` → `SDK Manager`
3. En la pestaña `SDK Tools`, marca:
   - Android SDK Command-line Tools
4. Haz clic en "Apply"

### Error: "Unable to locate Android SDK"

**Solución**:
```powershell
flutter config --android-sdk C:\Users\<TU_USUARIO>\AppData\Local\Android\Sdk
```

### Error: "Doctor found issues in 1 category"

**Solución**: Lee el mensaje de `flutter doctor` y sigue las instrucciones.

### Error: PATH no se actualiza

**Solución**: 
1. Reinicia completamente tu computadora
2. O cierra TODAS las ventanas de PowerShell/CMD y ábrelas de nuevo

---

## ⏱️ Tiempo Estimado de Instalación

- Descargar Flutter: 5-10 minutos (dependiendo de tu internet)
- Instalar Android Studio: 10-20 minutos
- Configurar todo: 10-15 minutos
- **TOTAL**: 30-45 minutos

---

## ✅ Checklist de Instalación

Marca cada paso cuando lo completes:

- [ ] Flutter descargado
- [ ] Flutter extraído en ubicación correcta
- [ ] Flutter agregado al PATH
- [ ] PowerShell reiniciado
- [ ] `flutter --version` funciona
- [ ] `flutter doctor` ejecutado
- [ ] Android Studio instalado (si desarrollas para Android)
- [ ] Licencias de Android aceptadas
- [ ] Emulador o dispositivo físico configurado
- [ ] `flutter devices` muestra al menos un dispositivo
- [ ] App ICPNA instalada con `flutter pub get`
- [ ] Código generado con `build_runner`

---

## 🎯 Comando Final para Ejecutar la App

Una vez todo esté instalado:

```powershell
# 1. Navega al proyecto
cd "c:\Users\dpovi\Desktop\23 november\icpna_english_app"

# 2. Verifica dispositivos
flutter devices

# 3. Instala dependencias
flutter pub get

# 4. Genera código
flutter pub run build_runner build --delete-conflicting-outputs

# 5. Ejecuta la app
flutter run
```

---

## 📞 ¿Necesitas Ayuda?

### Recursos Oficiales
- **Documentación Flutter**: https://docs.flutter.dev/
- **Flutter en YouTube**: https://www.youtube.com/@flutterdev
- **Comunidad Flutter en español**: https://flutter-es.io/

### Tutoriales de Instalación
- Video oficial: https://www.youtube.com/watch?v=Z6KZ3cTGBWw
- Guía paso a paso: https://docs.flutter.dev/get-started/install/windows

---

## 🚀 Alternativa: Usar un IDE con Flutter Incluido

Si la instalación manual es complicada, considera:

1. **Android Studio con Plugin de Flutter**
   - Descarga Android Studio
   - Instala el plugin de Flutter desde el marketplace
   - Android Studio descarga Flutter automáticamente

2. **VS Code con Extensión de Flutter**
   - Instala VS Code
   - Instala la extensión "Flutter" de Dart Code
   - La extensión te guía en la instalación

---

**Una vez instalado Flutter, vuelve a ejecutar `.\setup.ps1` y todo funcionará!** ✅

---

## 📝 Notas Importantes

1. **Flutter requiere al menos 2.5 GB de espacio** en disco
2. **La primera compilación puede tomar 5-10 minutos**
3. **Necesitas conexión a internet** para la instalación inicial
4. **Después de instalar, puedes trabajar offline**

---

¡Buena suerte con la instalación! 🎉
