# 📥 Enlaces de Descarga Directos

## 🚀 Todo lo que Necesitas Descargar

---

## 1️⃣ Flutter SDK

### Windows
**Descarga directa**: https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.16.0-stable.zip

**Tamaño**: ~1.5 GB

**Documentación oficial**: https://docs.flutter.dev/get-started/install/windows

---

## 2️⃣ Android Studio

### Windows (64-bit)
**Descarga directa**: https://redirector.gvt1.com/edgedl/android/studio/install/2023.1.1.28/android-studio-2023.1.1.28-windows.exe

**Tamaño**: ~1 GB

**Página oficial**: https://developer.android.com/studio

---

## 3️⃣ Git (Opcional pero útil)

**Descarga directa**: https://github.com/git-for-windows/git/releases/download/v2.43.0.windows.1/Git-2.43.0-64-bit.exe

**Tamaño**: ~50 MB

**Página oficial**: https://git-scm.com/download/win

---

## 4️⃣ Visual Studio Code (Opcional - Alternativa a Android Studio)

**Descarga directa**: https://code.visualstudio.com/sha/download?build=stable&os=win32-x64-user

**Tamaño**: ~90 MB

**Extensiones recomendadas**:
- Flutter: https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter
- Dart: https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code

---

## 📋 Orden de Instalación Recomendado

```
1. Flutter SDK ⬇️
   ↓
2. Extraer en C:\src\flutter
   ↓
3. Agregar al PATH
   ↓
4. Android Studio ⬇️
   ↓
5. Instalar SDK de Android
   ↓
6. Configurar App ICPNA
   ↓
7. ¡Listo! ✅
```

---

## 🔧 Verificación Después de Instalar

### Comandos para verificar:

```powershell
# Verificar Flutter
flutter --version

# Verificar todo el entorno
flutter doctor -v

# Ver dispositivos disponibles
flutter devices

# Verificar configuración de Android
flutter config --android-sdk
```

---

## 💾 Requisitos del Sistema

### Mínimos
- **OS**: Windows 10 o superior
- **Espacio**: 4 GB libre
- **RAM**: 8 GB
- **Procesador**: x64

### Recomendados
- **OS**: Windows 11
- **Espacio**: 10 GB libre
- **RAM**: 16 GB
- **Procesador**: Intel i5 o superior
- **SSD**: Para mejor rendimiento

---

## 🌐 Velocidades de Descarga Aproximadas

Con conexión de **10 Mbps**:
- Flutter: ~12 minutos
- Android Studio: ~8 minutos
- Git: ~30 segundos
- VS Code: ~1 minuto

Con conexión de **50 Mbps**:
- Flutter: ~2-3 minutos
- Android Studio: ~1-2 minutos
- Git: ~10 segundos
- VS Code: ~15 segundos

---

## 📦 Ubicaciones de Instalación Recomendadas

```
Flutter:
C:\src\flutter

Android Studio:
C:\Program Files\Android\Android Studio
(ubicación por defecto)

SDK de Android:
C:\Users\<TU_USUARIO>\AppData\Local\Android\Sdk
(ubicación por defecto)

Proyectos Flutter:
C:\Users\<TU_USUARIO>\FlutterProjects\
o
C:\dev\flutter_projects\
```

---

## 🔗 Links Adicionales Útiles

### Documentación
- **Flutter Docs**: https://docs.flutter.dev/
- **Dart Docs**: https://dart.dev/guides
- **Material Design**: https://material.io/

### Tutoriales
- **Flutter Codelab**: https://codelabs.developers.google.com/?product=flutter
- **Flutter YouTube**: https://www.youtube.com/@flutterdev
- **Curso gratuito (inglés)**: https://www.udemy.com/course/learn-flutter-beginners-course/

### Comunidad
- **Flutter en Reddit**: https://www.reddit.com/r/FlutterDev/
- **Stack Overflow**: https://stackoverflow.com/questions/tagged/flutter
- **Discord Flutter**: https://discord.com/invite/N7Yshp4

### Herramientas
- **Pub.dev** (paquetes): https://pub.dev/
- **Flutter Gems**: https://fluttergems.dev/
- **Flutter Awesome**: https://flutterawesome.com/

---

## 🎯 Checklist de Descargas

- [ ] Flutter SDK descargado
- [ ] Android Studio descargado
- [ ] Git descargado (opcional)
- [ ] VS Code descargado (opcional)
- [ ] Todos los archivos extraídos/instalados
- [ ] Flutter agregado al PATH
- [ ] Android SDK configurado
- [ ] Emulador creado o dispositivo conectado

---

## 🚨 Problemas Comunes de Descarga

### Descarga muy lenta
**Solución**: Usa un administrador de descargas como:
- Free Download Manager: https://www.freedownloadmanager.org/
- Internet Download Manager (IDM)

### Descarga se interrumpe
**Solución**: Los instaladores pueden reanudarse. Vuelve a intentar.

### No puedo descargar desde Google
**Solución**: 
- Verifica tu conexión a internet
- Desactiva temporalmente antivirus/firewall
- Usa VPN si hay restricciones regionales

---

## 📱 Después de Descargar Todo

Sigue esta guía:
1. **START_HERE.md** - Para instrucciones paso a paso
2. **INSTALL_FLUTTER.md** - Para instalación detallada
3. **QUICKSTART.md** - Para ejecutar la app rápidamente

---

## ⏱️ Tiempo Total Estimado

**Descargas**: 15-30 minutos (dependiendo de internet)
**Instalación**: 30-45 minutos
**Configuración**: 10-15 minutos

**TOTAL**: ~1-1.5 horas para tener todo funcionando

---

## ✅ ¿Terminaste de Instalar?

Ejecuta estos comandos para verificar:

```powershell
flutter doctor -v
```

Si ves algo como esto, ¡estás listo!:
```
[✓] Flutter (Channel stable, 3.16.0, on Microsoft Windows...)
[✓] Android toolchain - develop for Android devices
[✓] Android Studio (version 2023.1)
[✓] VS Code (version 1.84)
[✓] Connected device (1 available)
[✓] Network resources
```

---

**¡Una vez instalado todo, ejecuta `.\setup.ps1` en el proyecto y la app funcionará!** 🎉
