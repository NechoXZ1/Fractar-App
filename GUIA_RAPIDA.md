## GUÍA RÁPIDA - FRACTAR APP

### 📱 DESCRIPCIÓN DE LAS 5 PANTALLAS

#### **PANTALLA 1: Login (pantalla1.dart)**
- Autenticación con email y contraseña
- Integración con Google Sign-In
- Opción para registrarse o iniciar sesión
- Validación de campos
- Diseño con gradientes púrpura y azul

#### **PANTALLA 2: Bienvenida (pantalla2.dart)**
- Presentación del logo y nombre "FRACTAR"
- Eslogan "Imaginar Creando"
- Botón para continuar al Dashboard
- Opción para cerrar sesión
- Animaciones de entrada

#### **PANTALLA 3: Dashboard/Home (pantalla3.dart)**
- Panel de control con accesos rápidos
- 4 Cards de funcionalidades:
  - Catálogo de Productos
  - Gestión de Productos (CRUD)
  - Estadísticas
  - Soporte
- Información rápida (Total productos, Stock total)
- Botón flotante para crear productos

#### **PANTALLA 4: Catálogo de Productos (pantalla4.dart)**
- Visualización en grid de productos
- Barra de búsqueda
- Filtrado por categoría
- Vista detallada modal al seleccionar producto
- Información de precio, stock y descripción
- Botón para agregar al carrito

#### **PANTALLA 5: Gestión CRUD (pantalla5.dart)**
- Formulario para crear productos
- Campos: Nombre, Descripción, Precio, Categoría, URL Imagen, Stock
- Validación completa de campos
- Listado de productos con opciones de editar/eliminar
- Operaciones de crear, leer, actualizar y eliminar

---

### 🔧 CONFIGURACIÓN NECESARIA

#### Paso 1: Crear Proyecto Firebase
1. Ir a https://console.firebase.google.com/
2. Crear proyecto nuevo: "fractar-app"
3. Habilitar métodos de autenticación:
   - Email/Contraseña
   - Google Sign-In
4. Crear base de datos Firestore en modo prueba

#### Paso 2: Descargar google-services.json
1. En Firebase Console → Proyecto → Configuración
2. Descargar google-services.json
3. Copiar a: `android/app/google-services.json`

#### Paso 3: Actualizar firebase_options.dart
Reemplazar los valores de demostración con:
```
- apiKey
- appId
- messagingSenderId
- projectId
- storageBucket
```

#### Paso 4: Configurar OAuth en Google Cloud
1. Firebase Console → Autenticación → Google
2. Crear credencial OAuth 2.0
3. Configurar pantalla de consentimiento

---

### 📦 ESTRUCTURA DE FIRESTORE

```
firestore/
└── products (colección)
    └── documento
        ├── name: string
        ├── description: string
        ├── price: number
        ├── category: string
        ├── imageUrl: string
        ├── stock: number
        └── createdAt: timestamp
```

---

### 🚀 COMPILAR Y EJECUTAR

#### Debug (Emulador/Dispositivo)
```bash
cd fractar_app
flutter run
```

#### Build APK Debug
```bash
flutter build apk --debug
```

#### Build APK Release
```bash
flutter build apk --release
```

APK estará en: `build/app/outputs/flutter-apk/app-release.apk`

#### Build APK Split por ABI (más pequeños)
```bash
flutter build apk --release --split-per-abi
```

---

### 🔐 FUNCIONES DE AUTENTICACIÓN

**AuthService** maneja:
- Registro con email
- Inicio de sesión con email
- Inicio de sesión con Google
- Cerrar sesión
- Resetear contraseña

**AuthProvider** (State Management):
- Gestiona estado de autenticación
- Notifica cambios a widgets
- Maneja errores y loading

---

### 📊 FUNCIONES FIRESTORE

**FirestoreService** maneja CRUD:
- **C**reate: `createProduct()`
- **R**ead: `getProductsStream()`, `getProduct()`
- **U**pdate: `updateProduct()`
- **D**elete: `deleteProduct()`
- **Search**: `searchProducts()`, `getProductsByCategory()`

**ProductProvider**:
- Proporciona productos a la UI
- Gestiona búsqueda y filtrado
- Maneja operaciones CRUD

---

### 🎨 TEMA Y COLORES

- **Primario**: Purple (Colors.purple.shade700)
- **Secundario**: Blue (Colors.blue.shade600)
- **Gradientes**: Combinación de Purple → Blue
- **Acentos**: Green (stock), Orange (editar), Red (eliminar)

---

### ⚙️ DEPENDENCIAS PRINCIPALES

```yaml
firebase_core: ^2.24.2
firebase_auth: ^4.15.3
cloud_firestore: ^4.14.0
google_sign_in: ^6.1.6
provider: ^6.0.8
```

---

### 🐛 PROBLEMAS COMUNES

**Error: "No Firebase Project"**
→ Verifica firebase_options.dart con credenciales correctas

**Error: "google-services.json not found"**
→ Descarga desde Firebase y coloca en android/app/

**APK muy grande**
→ Usa `--split-per-abi` para dividir por arquitectura

**Auth fallida en emulador**
→ Verifica que emulador tenga Google Play Services

---

### 📝 NOTAS IMPORTANTES

1. **Credenciales**: firebase_options.dart tiene valores demo
   → Reemplaza con valores reales de tu Firebase

2. **Seguridad**: Las credenciales no deben estar en control de versiones
   → Configura .gitignore adecuadamente

3. **Pruebas**: Crea datos de prueba en Firestore
   → Pantalla 5 permite crear productos fácilmente

4. **Producción**: 
   → Configura reglas de seguridad en Firestore
   → Habilita solo métodos auth necesarios
   → Configura dominio autorizado en Google OAuth

---

### 💡 TIPS DE USO

- **Buscar productos**: Usa la barra en Pantalla 4
- **Filtrar por categoría**: Chips en Pantalla 4
- **Crear productos**: Botón flotante en Pantalla 3 o forma en Pantalla 5
- **Editar producto**: Menú popup en Pantalla 5
- **Ver detalles**: Toca card en Pantalla 4

---

**¡La app está lista para usar! Solo necesitas configurar Firebase** 🚀
