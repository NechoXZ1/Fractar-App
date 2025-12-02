# DATOS DE EJEMPLO PARA FIRESTORE

Copia estos datos a tu Firestore Database para probar la aplicación.

## Estructura de Colección

**Nombre de Colección**: `products`

## Documentos de Ejemplo

Crea los siguientes documentos en la colección `products`:

### Documento 1: Kit Fractar Básico

```json
{
  "name": "Kit Fractar Básico",
  "description": "Kit educativo introductorio con materiales concretos para exploración creativa. Incluye: bloques, figuras geométricas, colores y manual pedagógico.",
  "price": 45.99,
  "category": "Kits",
  "imageUrl": "https://via.placeholder.com/300x300?text=Kit+Basico",
  "stock": 15,
  "createdAt": "2025-01-15T10:00:00Z"
}
```

### Documento 2: Kit Fractar Avanzado

```json
{
  "name": "Kit Fractar Avanzado",
  "description": "Kit completo para talleres avanzados. Incluye: herramientas de precisión, materiales especializados, guías de facilitador y acceso a plataforma online.",
  "price": 89.99,
  "category": "Kits",
  "imageUrl": "https://via.placeholder.com/300x300?text=Kit+Avanzado",
  "stock": 8,
  "createdAt": "2025-01-14T10:00:00Z"
}
```

### Documento 3: Capacitación Docentes

```json
{
  "name": "Capacitación Docentes - 20 horas",
  "description": "Formación intensiva para docentes sobre metodología Fractar. Incluye certificado y acceso a recursos digitales. Virtual o presencial.",
  "price": 150.00,
  "category": "Capacitaciones",
  "imageUrl": "https://via.placeholder.com/300x300?text=Capacitacion",
  "stock": 5,
  "createdAt": "2025-01-13T10:00:00Z"
}
```

### Documento 4: Materiales Didácticos Pack

```json
{
  "name": "Materiales Didácticos Pack",
  "description": "Pack de materiales para múltiples usos: cartulinas especiales, pegantes especializados, marcadores profesionales y más. Recargable.",
  "price": 35.50,
  "category": "Materiales",
  "imageUrl": "https://via.placeholder.com/300x300?text=Materiales",
  "stock": 20,
  "createdAt": "2025-01-12T10:00:00Z"
}
```

### Documento 5: Taller Presencial Expresión

```json
{
  "name": "Taller Presencial - Expresión Creativa",
  "description": "Taller de 4 horas para niños y jóvenes. Desarrolla creatividad, pensamiento crítico y colaboración. Incluye material y merienda.",
  "price": 25.00,
  "category": "Talleres",
  "imageUrl": "https://via.placeholder.com/300x300?text=Taller",
  "stock": 30,
  "createdAt": "2025-01-11T10:00:00Z"
}
```

### Documento 6: Servicio Co-Diseño

```json
{
  "name": "Servicio Co-Diseño Personalizado",
  "description": "Servicio de diseño personalizado de experiencias educativas para instituciones. Incluye diagnóstico, diseño e implementación. Mínimo 10 horas.",
  "price": 500.00,
  "category": "Servicios",
  "imageUrl": "https://via.placeholder.com/300x300?text=Codeseno",
  "stock": 1,
  "createdAt": "2025-01-10T10:00:00Z"
}
```

## Cómo Agregar los Datos

### Opción 1: Manualmente en Firebase Console

1. Abre [Firebase Console](https://console.firebase.google.com/)
2. Ve a Firestore Database
3. Crea una nueva colección: `products`
4. Para cada documento:
   - Clic en "Agregar documento"
   - Llena los campos (puedes copiar-pegar JSON)
   - Haz clic en "Guardar"

### Opción 2: Usando Firebase CLI

```bash
# Instalar Firebase CLI
npm install -g firebase-tools

# Autenticarse
firebase login

# Importar datos (si tienes JSON)
firebase firestore:import data.json --account=tu-proyecto
```

### Opción 3: Desde la App

1. Abre la app en Pantalla 5 (CRUD)
2. Llena el formulario con los datos
3. Haz clic en "Crear Producto"

## Categorías Disponibles

- **Kits**: Productos físicos educativos
- **Materiales**: Materiales de consumo
- **Capacitaciones**: Formaciones y entrenamientos
- **Talleres**: Talleres y laboratorios
- **Servicios**: Servicios profesionales
- **Eventos**: Eventos especiales

## Imágenes Placeholder

Las URLs de ejemplo usan `placeholder.com`. Para usar imágenes reales:

1. Sube imágenes a Firebase Storage
2. Copia las URLs públicas
3. Actualiza los campos `imageUrl` en Firestore

O usa URLs de imágenes públicas de internet.

## Validación de Datos

Asegúrate que cada documento tenga:

- `name` (string): No vacío
- `description` (string): Mínimo 10 caracteres
- `price` (number): Mayor a 0
- `category` (string): Una de las categorías
- `imageUrl` (string): URL válida
- `stock` (number): Mayor o igual a 0
- `createdAt` (timestamp): Fecha en ISO 8601 o timestamp Firebase

## Notas

- Los datos de ejemplo son ficticios
- Las imágenes placeholder funcionarán inicialmente
- Puedes eliminar y crear nuevos datos fácilmente desde la app
- La app sincroniza en tiempo real con Firestore

## Próximas Opciones

- Agregar más productos desde la app (Pantalla 5)
- Editar productos existentes
- Eliminar productos que no necesites
- Exportar datos a JSON para backup

---

¡Con estos datos la app está lista para demostración! 🚀
