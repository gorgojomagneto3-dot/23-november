# ICPNA English App - Setup Script
# Este script configura el proyecto Flutter

Write-Host "🚀 Configurando ICPNA English Learning App..." -ForegroundColor Cyan

# 1. Verificar Flutter
Write-Host "`n📦 Verificando instalación de Flutter..." -ForegroundColor Yellow
flutter --version
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Flutter no está instalado o no está en el PATH" -ForegroundColor Red
    exit 1
}

# 2. Limpiar proyecto
Write-Host "`n🧹 Limpiando proyecto..." -ForegroundColor Yellow
flutter clean

# 3. Obtener dependencias
Write-Host "`n📥 Instalando dependencias..." -ForegroundColor Yellow
flutter pub get
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Error al instalar dependencias" -ForegroundColor Red
    exit 1
}

# 4. Generar código Hive
Write-Host "`n⚙️ Generando adaptadores de Hive..." -ForegroundColor Yellow
Write-Host "Esto puede tomar unos minutos..." -ForegroundColor Gray
flutter pub run build_runner build --delete-conflicting-outputs
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️ Hubo un problema al generar código. Intentando de nuevo..." -ForegroundColor Yellow
    flutter pub run build_runner build --delete-conflicting-outputs
}

# 5. Crear directorios de assets
Write-Host "`n📁 Creando directorios de assets..." -ForegroundColor Yellow
$assetDirs = @("assets\audio", "assets\images", "assets\data")
foreach ($dir in $assetDirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        Write-Host "  ✓ Creado: $dir" -ForegroundColor Green
    } else {
        Write-Host "  ✓ Ya existe: $dir" -ForegroundColor Gray
    }
}

# 6. Verificar configuración
Write-Host "`n🔍 Verificando configuración..." -ForegroundColor Yellow
flutter doctor
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️ Hay algunos problemas con la configuración de Flutter" -ForegroundColor Yellow
    Write-Host "Revisa la salida de 'flutter doctor' arriba" -ForegroundColor Yellow
}

# Resumen final
Write-Host "`n✅ ¡Configuración completa!" -ForegroundColor Green
Write-Host "`nPara ejecutar la aplicación:" -ForegroundColor Cyan
Write-Host "  flutter run" -ForegroundColor White
Write-Host "`nPara ver dispositivos disponibles:" -ForegroundColor Cyan
Write-Host "  flutter devices" -ForegroundColor White
Write-Host "`nPara generar APK de Android:" -ForegroundColor Cyan
Write-Host "  flutter build apk --release" -ForegroundColor White
Write-Host ""
