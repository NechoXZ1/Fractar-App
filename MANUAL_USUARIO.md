# MANUAL DE USUARIO - FRACTAR APP

## 📱 Bienvenido a FRACTAR

Una aplicación móvil educativa que integra arte, ciencia y conciencia en el proceso de aprendizaje.

---

## 🚀 PRIMEROS PASOS

### 1. Descargar e Instalar

1. Descarga el archivo APK: `app-release.apk`
2. Abre el archivo en tu dispositivo Android
3. Haz clic en "Instalar"
4. Espera a que termine la instalación
5. Haz clic en "Abrir"

### 2. Primera Vez

Al abrir por primera vez, verás la pantalla de **Login**.

---

## 📋 LAS 5 PANTALLAS PRINCIPALES

### 🔐 PANTALLA 1: LOGIN

**¿Qué es?** Tu punto de acceso a la aplicación.

**Opciones:**

1. **Registrarse con Email**
   - Escribe tu correo electrónico
   - Crea una contraseña (mín. 6 caracteres)
   - Haz clic en "Registrarse"

2. **Iniciar Sesión**
   - Ingresa email y contraseña
   - Haz clic en "Iniciar sesión"

3. **Google Sign-In** (Recomendado)
   - Haz clic en "Inicia sesión con Google"
   - Selecciona tu cuenta Google
   - ¡Listo!

**💡 Tip:** Usa Google Sign-In para una experiencia más rápida.

---

### 🎨 PANTALLA 2: BIENVENIDA

**¿Qué es?** Una presentación hermosa de FRACTAR.

**Elementos:**

- Logo de FRACTAR (icono de paleta)
- Nombre: "FRACTAR"
- Eslogan: "Imaginar Creando"
- Descripción de la misión

**Acciones:**

1. **"Comenzar"** → Va al Dashboard
2. **"Cerrar sesión"** → Vuelve al Login

**🎬 Detalle:** Tiene animaciones suaves de entrada.

---

### 📊 PANTALLA 3: DASHBOARD

**¿Qué es?** El corazón de la aplicación. Tu panel de control.

**Secciones:**

#### 🔝 Encabezado
- Saludo personalizado: "Hola, [tu nombre]"
- Descripción de FRACTAR

#### 🎯 Funcionalidades Principales (4 Cards)

1. **Catálogo de Productos**
   - Ver todos nuestros productos
   - Click → Va a Pantalla 4

2. **Gestión de Productos**
   - Crear, editar o eliminar productos
   - Click → Va a Pantalla 5

3. **Estadísticas**
   - Datos de actividad
   - Click → En desarrollo

4. **Soporte**
   - Contáctanos
   - Click → En desarrollo

#### 📈 Información Rápida
- **Total Productos:** Número de productos en la base de datos
- **Stock Total:** Cantidad total de items en stock

#### ➕ Botón Flotante
- Botón redondo en esquina inferior derecha
- Haz clic para crear nuevo producto

**🎯 Menú Desplegable (esquina superior derecha):**
- Perfil
- Cerrar sesión

---

### 🛍️ PANTALLA 4: CATÁLOGO DE PRODUCTOS

**¿Qué es?** Visualiza todos los productos disponibles.

**Características:**

#### 🔍 Barra de Búsqueda
- Escribe palabras clave
- Busca por nombre o categoría
- Resultados en tiempo real

#### 🏷️ Filtros por Categoría
- Botones de categoría disponibles
- "Todos" → Muestra todo
- Selecciona una categoría para filtrar

#### 📦 Tarjetas de Producto
Cada tarjeta muestra:
- Imagen del producto
- Nombre
- Categoría
- Precio (en verde)
- Estado de stock

**Stock States:**
- 🟢 "X en stock" → Disponible
- 🔴 "Agotado" → No disponible

#### 🔎 Ver Detalles
Haz clic en cualquier producto para:
- Ver descripción completa
- Ver precio detallado
- Ver stock disponible
- **Agregar al carrito** (botón azul)

---

### ➕ PANTALLA 5: GESTIÓN CRUD

**¿Qué es?** Crea, edita y elimina productos (área administrativa).

**Estructura:**

#### 📝 Formulario (Parte Superior)

Campos a llenar:

1. **Nombre del Producto**
   - Ejemplo: "Kit Fractar Básico"
   - Requerido

2. **Descripción**
   - Detalles del producto
   - Mínimo 10 caracteres
   - Requerido

3. **Precio ($)**
   - Número con decimales
   - Ejemplo: 45.99
   - Requerido

4. **Categoría**
   - Ejemplos: Kits, Materiales, Capacitaciones
   - Requerido

5. **URL de Imagen**
   - Link a una imagen en internet
   - Puede dejarse vacío
   - Opcional

6. **Stock**
   - Cantidad disponible
   - Número entero
   - Requerido

**Botones:**

- **"Crear Producto"** (Crear nuevo)
  - Llena todo y haz clic
  - Se guardará en la base de datos

- **"Actualizar"** (Editar producto)
  - Selecciona un producto
  - Modifica los datos
  - Haz clic en "Actualizar"

- **"Limpiar"**
  - Borra todos los campos

#### 📋 Listado de Productos (Parte Inferior)

Muestra todos los productos con:
- Imagen miniatura
- Nombre
- Precio
- Stock
- Botón de menú (...) para:
  - **Editar:** Carga el producto en el formulario
  - **Eliminar:** Elimina el producto (con confirmación)

**Ejemplo de Flujo:**

1. Llena nombre: "Mis Materiales"
2. Escribe descripción: "Pack completo de materiales educativos"
3. Precio: 35.50
4. Categoría: "Materiales"
5. Haz clic en **"Crear Producto"**
6. ¡Producto creado! Aparece en la lista
7. Para editar: Haz clic en "Editar" del producto
8. Modifica los campos
9. Haz clic en **"Actualizar"**
10. Para eliminar: Menú (...) → "Eliminar" → Confirmar

---

## 🎮 INTERACCIONES COMUNES

### Crear un Producto

```
Dashboard → Botón flotante (+)
     ↓
Pantalla 5
     ↓
Llenar formulario
     ↓
Clic "Crear Producto"
     ↓
¡Listo! Aparece en listado
```

### Buscar un Producto

```
Dashboard → "Catálogo de Productos"
     ↓
Pantalla 4
     ↓
Escribir en barra de búsqueda
     ↓
Ver resultados
```

### Editar un Producto

```
Dashboard → "Gestión de Productos"
     ↓
Pantalla 5
     ↓
Clic en "Editar" del producto
     ↓
Modificar datos
     ↓
Clic "Actualizar"
```

### Eliminar un Producto

```
Pantalla 5
     ↓
Clic en menú (...) del producto
     ↓
"Eliminar"
     ↓
Confirmar eliminación
     ↓
¡Eliminado!
```

---

## 🎨 COLORES Y DISEÑO

- **Morado:** Color principal (Fractar)
- **Azul:** Color secundario
- **Verde:** Indica disponibilidad/éxito
- **Naranja:** Indicador de edición
- **Rojo:** Indicador de eliminar
- **Gradientes:** Para un diseño moderno

---

## 💾 DATOS PERSISTENTES

- ✅ Todos los datos se guardan en **Firestore** (nube)
- ✅ Los cambios se sincronizan **en tiempo real**
- ✅ Accede desde cualquier dispositivo con tu cuenta
- ✅ Los datos nunca se pierden

---

## ⚙️ CONFIGURACIÓN

### Cerrar Sesión

1. Ve a cualquier pantalla
2. Toca el menú (⋮) arriba
3. Selecciona "Cerrar sesión"
4. Volverás al login

### Cambiar Cuenta

1. Cierra la sesión actual
2. Inicia con otra cuenta

---

## 🆘 PROBLEMAS COMUNES

### "No puedo iniciar sesión"
- Verifica email y contraseña
- Usa Google Sign-In (más fácil)
- Conecta a internet

### "No veo los productos"
- Verifica conexión internet
- Espera a que cargue la página
- Recarga la aplicación

### "No puedo crear productos"
- Verifica que todos los campos sean válidos
- Lee los mensajes de error
- Asegúrate que el precio sea un número

### "Imagen no se ve"
- Verifica que la URL sea válida
- Usa URLs públicas (no locales)
- Deja vacío si no tienes URL

### "Aplicación lenta"
- Cierra otras apps
- Recarga la aplicación
- Verifica tu conexión WiFi

---

## 🔒 SEGURIDAD

- Tu contraseña está protegida por Firebase
- No guardamos información sensible
- Google Sign-In es seguro (certificado Google)
- Los datos están cifrados en tránsito

---

## 📞 SOPORTE

¿Problemas o sugerencias?

1. Verifica la guía rápida: `GUIA_RAPIDA.md`
2. Revisa la instalación: `INSTALACION_DETALLADA.md`
3. Contacta al equipo de ArtCC

---

## ✨ CONSEJOS Y TRUCOS

1. **Búsqueda rápida:** Usa la barra de búsqueda en Pantalla 4
2. **Filtra por categoría:** Usa los chips de filtro
3. **Crea primero datos de prueba:** Llena algunos productos en Pantalla 5
4. **Usa Google Sign-In:** Es más rápido y seguro
5. **Sincronización:** Los datos se actualizan automáticamente entre dispositivos

---

## 🎯 CASOS DE USO

### Caso 1: Docente
1. Inicia sesión
2. Ve al Dashboard
3. Consulta stock disponible
4. Selecciona productos para talleres
5. Coordina compras

### Caso 2: Administrador
1. Inicia sesión
2. Pantalla 5: Crea nuevos productos
3. Edita precios y stock
4. Elimina productos descontinuados

### Caso 3: Cliente
1. Inicia sesión
2. Pantalla 4: Busca productos
3. Ve detalles completos
4. Agrega al carrito

---

## 📊 FUNCIONES FUTURAS

- 🛒 Carrito de compras completo
- 💳 Pasarela de pago
- 📊 Reportes y estadísticas
- 🔔 Notificaciones
- 👥 Perfiles de usuario
- ⭐ Sistema de reseñas

---

¡Gracias por usar FRACTAR! 🎨✨

**"Imaginar Creando"**
