# FRACTAR - Imaginar Creando

Aplicación móvil Flutter para ArtCC Fractar, una solución innovadora que integra arte, ciencia y conciencia en el proceso educativo.

## Características

- ✅ **Autenticación con Firebase**: Registro e inicio de sesión con email y Google
- ✅ **5 Pantallas Navegables**:
  - **Pantalla 1**: Login con Firebase Google Auth
  - **Pantalla 2**: Bienvenida con animaciones
  - **Pantalla 3**: Dashboard con Cards de funcionalidades
  - **Pantalla 4**: Catálogo de productos con búsqueda y filtros
  - **Pantalla 5**: Gestión CRUD de productos

- ✅ **Firestore Integration**: Base de datos en la nube
- ✅ **CRUD Completo**: Crear, leer, actualizar y eliminar productos
- ✅ **Validación de Campos**: Formularios con validación robusta
- ✅ **UI/UX Moderna**: Diseño con gradientes y animaciones

## Requisitos Previos

- Flutter 3.10.1 o superior
- Dart 3.0.0 o superior
- Android SDK (para compilar APK)
- Proyecto Firebase configurado

## Instalación

1. Clona o descarga el proyecto
2. Navega al directorio del proyecto:
   ```bash
   cd fractar_app
   ```

3. Obtén las dependencias:
   ```bash
   flutter pub get
   ```

## Configuración de Firebase

### Para Android:

1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Crea un nuevo proyecto
3. Agrega una app Android con el paquete `com.artcc.fractar_app`
4. Descarga `google-services.json` y colócalo en `android/app/`
5. Habilita la autenticación con Email/Password y Google
6. Habilita Firestore Database

### Actualiza `firebase_options.dart`:

Reemplaza los valores de demostración con tus credenciales reales de Firebase.

## Ejecución

### En modo debug (emulador o dispositivo):
```bash
flutter run
```

### Compilar APK Release:
```bash
flutter build apk --release
```

El APK se encontrará en: `build/app/outputs/flutter-apk/app-release.apk`

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada
├── firebase_options.dart     # Configuración de Firebase
├── models/
│   └── product.dart         # Modelo de datos
├── services/
│   ├── auth_service.dart    # Servicio de autenticación
│   └── firestore_service.dart # Servicio de Firestore
├── providers/
│   ├── auth_provider.dart   # Provider de autenticación
│   └── product_provider.dart # Provider de productos
└── screens/
    ├── pantalla1.dart       # Login
    ├── pantalla2.dart       # Bienvenida
    ├── pantalla3.dart       # Dashboard
    ├── pantalla4.dart       # Catálogo
    └── pantalla5.dart       # CRUD
```

## Características Implementadas

### Autenticación
- Registro con email y contraseña
- Inicio de sesión con Firebase
- Integración con Google Sign-In
- Reseteo de contraseña

### Gestión de Productos
- **Crear**: Formulario con validación completa
- **Leer**: Vista en grid y detalle modal
- **Actualizar**: Edición de productos existentes
- **Eliminar**: Con confirmación

### UI/UX
- Animaciones de entrada
- Cards interactivas
- Búsqueda y filtrado por categoría
- Tema con colores degradados
- Soporte para Material Design 3

## Notas Importantes

1. **Firebase Credentials**: El archivo `firebase_options.dart` contiene valores de demostración. Reemplázalos con tus credenciales reales.

2. **Google Services JSON**: Necesario para Android. Obtenerlo de Firebase Console.

3. **iOS**: Para iOS, requiere configuración adicional de GoogleSignIn en Xcode.

4. **Producción**: Antes de publicar, actualiza todos los valores de configuración y credenciales.

## Troubleshooting

### Error: "No Firebase credentials found"
- Verifica que `firebase_options.dart` tenga las credenciales correctas
- Asegúrate que `google-services.json` esté en `android/app/`

### Error: "Flutter not found"
- Verifica que Flutter esté en tu PATH
- Ejecuta `flutter doctor` para diagnóstico

### APK muy grande
- Ejecuta: `flutter build apk --release --split-per-abi`

## Licencia

Proyecto desarrollado para ArtCC Fractar - 2025

## Soporte

Para más información sobre FRACTAR, visita la documentación oficial de ArtCC.

---

**Desarrollado con ❤️ usando Flutter**
