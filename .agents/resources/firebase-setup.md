# 📚 Configuración de Firebase - Juguetería

1. **Vínculo**: Ejecutar `flutterfire configure`.
2. **Colecciones**: Asegurarse de crear la tabla `empleados`.
3. **Seguridad**: Solo el administrador autenticado puede modificar la tabla de empleados.
   ```javascript
   allow read, write: if request.auth != null;