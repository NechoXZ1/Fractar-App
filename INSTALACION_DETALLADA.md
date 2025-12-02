# INSTALACIÓN Y CONFIGURACIÓN DETALLADA

## Paso 1: Requisitos Previos

### Sistemas Operativos Soportados
- Windows 10/11
- macOS 10.15+
- Linux (Ubuntu 18.04+)

### Software Requerido
- Flutter SDK 3.10.1+
- Android SDK (API 21+)
- Java JDK 11+
- Git

### Verificar Instalación
```bash
flutter doctor
flutter --version
dart --version
```

## Paso 2: Clonar o Descargar el Proyecto

```bash
# Opción 1: Clonar desde repositorio
git clone <repositorio>

# Opción 2: Descargar ZIP y extraer
# Luego navegar a la carpeta
cd fractar_app
```

## Paso 3: Obtener Dependencias

```bash
# Descargar todas las dependencias
flutter pub get

# Actualizar dependencias a versiones más recientes (opcional)
flutter pub upgrade
```

## Paso 4: Configuración de Firebase

### A. Crear Proyecto en Firebase Console

1. Ir a https://console.firebase.google.com/
2. Hacer clic en "Crear proyecto"
3. Nombre: "Fractar" o similar
4. Seleccionar región más cercana
5. Crear proyecto

### B. Agregar Aplicación Android

1. En Firebase Console, hacer clic en ⚙️ (Configuración)
2. Ir a "Tus apps"
3. Hacer clic en "Agregar app" → Android
4. Llenar datos:
   - **Package name**: `com.artcc.fractar_app`
   - **Nickname**: `Fractar Mobile`
   - **SHA-1 (opcional)**: Para compilación de release

5. Descargar `google-services.json`
6. Guardar en: `android/app/google-services.json`

### C. Habilitar Métodos de Autenticación

1. En Firebase Console → Autenticación → Métodos de acceso
2. Habilitar:
   - ✅ Email/Contraseña
   - ✅ Google

### Configuración de Google Sign-In

1. Firebase Console → Autenticación → Métodos de acceso
2. Hacer clic en "Google"
3. Habilitar y guardar

### D. Crear Base de Datos Firestore

1. Firebase Console → Firestore Database
2. "Crear base de datos"
3. Modo: Iniciar en modo prueba (para desarrollo)
4. Ubicación: Región más cercana
5. Crear

## Paso 5: Actualizar Configuración de Firebase

Abrir: `lib/firebase_options.dart`

Reemplazar valores de demostración con datos reales de Firebase:

```dart
// En Firebase Console → Configuración del Proyecto
// Ir a "Tu app" → Android

static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'TU_API_KEY_AQUI',           // Web API Key
  appId: 'TU_APP_ID_AQUI',             // AppID
  messagingSenderId: 'TU_SENDER_ID',   // Sender ID
  projectId: 'tu-proyecto',            // Project ID
  storageBucket: 'tu-proyecto.appspot.com',
);
```

**Dónde encontrar estos valores:**
- Ir a Firebase Console → Configuración → Configuración del proyecto
- Pestaña "General"
- Buscar "Tu app" Android

## Paso 6: Ejecutar la Aplicación

### Opción A: En Emulador

```bash
# 1. Abrir Android Studio y crear emulador (si no existe)
# 2. Ejecutar flutter doctor para verificar
flutter doctor

# 3. Ejecutar la app
flutter run
```

### Opción B: En Dispositivo Físico

```bash
# 1. Conectar dispositivo con USB
# 2. Habilitar Depuración USB en el dispositivo
# 3. Ejecutar:
flutter run
```

### Verificar Dispositivos Disponibles
```bash
flutter devices
```

## Paso 7: Compilar APK

### APK Debug (para pruebas)

```bash
flutter build apk --debug
```

Ubicación: `build/app/outputs/flutter-apk/app-debug.apk`

### APK Release (para producción)

```bash
flutter build apk --release
```

Ubicación: `build/app/outputs/flutter-apk/app-release.apk`

### APK Split por ABI (recomendado)

```bash
flutter build apk --release --split-per-abi
```

Ubicación: `build/app/outputs/flutter-apk/`
- `app-arm64-v8a-release.apk` (para dispositivos ARM64)
- `app-armeabi-v7a-release.apk` (para dispositivos ARM32)
- `app-x86_64-release.apk` (para emuladores x86)

## Paso 8: Instalar APK en Dispositivo

```bash
# Instalar
adb install build/app/outputs/flutter-apk/app-release.apk

# O automáticamente
flutter install
```

## Troubleshooting

### Error: "java.lang.Exception: Unable to generate build number"

```bash
# Solución:
cd android
./gradlew clean
cd ..
flutter build apk --release
```

### Error: "firebaseCore" not found

```bash
# Solución:
flutter pub get
flutter pub upgrade firebase_core
```

### Error: "google-services.json not found"

- Verifica que `google-services.json` esté en `android/app/`
- El archivo no debe tener espacios en la ruta
- Ejecutar: `flutter clean` y luego `flutter pub get`

### Error de Credenciales Firebase

1. Verifica que `firebase_options.dart` tenga datos correctos
2. Abre Firebase Console y copia exactamente los valores
3. Guarda los cambios
4. Ejecuta `flutter clean && flutter pub get`

### APK muy grande

- Usa `--split-per-abi` para compilaciones separadas
- Usa `--release` en lugar de `--debug`
- Ejecuta análisis: `flutter build apk --analyze-size`

---

## Configuración de Firestore para Desarrollo

### Crear Datos de Ejemplo

1. Firebase Console → Firestore Database
2. Crear colección: `products`
3. Agregar documentos con estructura:

```json
{
  "name": "Kit Fractar Básico",
  "description": "Kit educativo para niños",
  "price": 25.99,
  "category": "Kits",
  "imageUrl": "https://example.com/image.jpg",
  "stock": 10,
  "createdAt": 2025-01-01T00:00:00Z
}
```

### Reglas de Seguridad (Desarrollo)

```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

**⚠️ Para producción, usar reglas más restrictivas**

---

## Información para la App Store

Cuando estés listo para publicar:

1. **Google Play Store**:
   - Generar key (keystore)
   - Compilar signed APK
   - Crear cuenta developer ($25 USD)

2. **Apple App Store** (si necesitas iOS):
   - Xcode configurado
   - Apple Developer Account ($99 USD/año)
   - Certificates y Provisioning Profiles

---

¡Listo! La app debería estar funcionando correctamente. 🎉
