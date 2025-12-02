## CONFIGURACIÓN PARA PRODUCCIÓN

Cuando estés listo para publicar tu aplicación en Google Play Store.

### 1. Generar Keystore (Certificado Digital)

```bash
keytool -genkey -v -keystore ~/fractar-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload

# Responde las preguntas:
# - Contraseña del keystore: [Tu contraseña]
# - Nombre: [Tu nombre]
# - Unidad Organizativa: ArtCC
# - Organización: ArtCC Fractar
# - Ciudad: [Tu ciudad]
# - Provincia: [Tu provincia]
# - País: CO
```

El archivo `fractar-key.jks` se creará.

### 2. Configurar el Build

Editar: `android/key.properties`

```properties
storePassword=TU_CONTRASEÑA_KEYSTORE
keyPassword=TU_CONTRASEÑA_CLAVE
keyAlias=upload
storeFile=fractar-key.jks
```

### 3. Actualizar Versión

Editar: `pubspec.yaml`

```yaml
version: 1.0.0+1  # Incrementar para cada release
```

### 4. Compilar APK Firmado

```bash
flutter build apk --release
```

El APK estará en: `build/app/outputs/flutter-apk/app-release.apk`

### 5. Compilar App Bundle (Recomendado para Play Store)

```bash
flutter build appbundle --release
```

El bundle estará en: `build/app/outputs/bundle/release/app-release.aab`

---

## REGLAS DE SEGURIDAD FIRESTORE (PRODUCCIÓN)

Cambiar modo de prueba a producción:

```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /products/{document=**} {
      // Cualquiera puede leer productos
      allow read: if true;
      
      // Solo usuarios autenticados pueden crear/editar/borrar
      allow create, update, delete: if request.auth != null && 
        request.auth.uid == request.resource.data.userId;
    }
  }
}
```

---

## CHECKLIST ANTES DE PUBLICAR

- [ ] Actualizar `firebase_options.dart` con credenciales reales
- [ ] Cambiar versión en `pubspec.yaml`
- [ ] Generar keystore (`fractar-key.jks`)
- [ ] Configurar `android/key.properties`
- [ ] Actualizar reglas de Firestore
- [ ] Deshabilitar Google Play Services en Firestore si no lo necesitas
- [ ] Probar app en múltiples dispositivos
- [ ] Verificar que todas las imágenes carguen correctamente
- [ ] Probar autenticación Google completa
- [ ] Revisar mensajes de error
- [ ] Documentar cambios de versión

---

## PUBLICAR EN GOOGLE PLAY STORE

### Requisitos

1. Cuenta Google Play Developer ($25 USD de una sola vez)
2. Aplicación compilada como `.aab`
3. Icono de app (512x512 PNG)
4. Screenshots (mínimo 2)
5. Descripción breve (80 caracteres max)
6. Descripción completa (4000 caracteres max)

### Pasos

1. Ir a [Google Play Console](https://play.google.com/console)
2. Crear nuevo app
3. Llenar información básica
4. Configurar tienda (descripción, imágenes)
5. Configurar contenido (rating)
6. Compilación → Cargar `.aab`
7. Revisar y enviar

### Timeline

- Envío: Inmediato
- Revisión: 2-4 horas usualmente
- Publicación: Automática tras aprobación

---

## ACTUALIZAR LA APP

Para nuevas versiones:

1. Cambiar versión en `pubspec.yaml`:
   ```yaml
   version: 1.0.1+2
   ```

2. Compilar y subir a Play Store

3. Usuarios actualizarán automáticamente

---

## ANALÍTICAS

Agregar Google Analytics:

1. Firebase Console → Analytics
2. Habilitar para Android
3. Agregar al código si lo deseas

---

## MONITOREO EN PRODUCCIÓN

### Firebase Console - Performance

Ver:
- Tiempo de inicio de app
- Velocidad de carga
- Crashes
- Errores

### Firebase Console - Crashlytics

- Monitora crashes automáticamente
- Recibe notificaciones de errores
- Prioriza por impacto

---

## CONTACTA AL USUARIO

Agregar correo de soporte:

1. Crear correo: `soporte@artcc.com`
2. Agregar en Play Store
3. Responder a todas las reseñas

---

¡Tu app está lista para el mundo! 🚀
