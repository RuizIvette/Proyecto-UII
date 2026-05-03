# 💻 Skill de Código - Juguetería

Estándares técnicos para la gestión de la juguetería.

## Arquitectura
- **Models**: `EmpleadoModel` (id, nombre, puesto, usuario, contraseña), `JugueteModel`.
- **Services**: `FirestoreService` para persistencia en colecciones `empleados` y `juguetes`.
- **Utils**: `CryptoHelper` para hashear contraseñas de empleados.

## Operaciones CRUD
- ✅ **CREATE**: Alta de nuevos empleados en la base de datos.
- ✅ **READ**: Listado en tiempo real de la plantilla.
- ✅ **UPDATE**: Edición de perfiles y roles.
- ✅ **DELETE**: Baja de registros del sistema.

## Reglas de Implementación
- Las contraseñas en la tabla `empleados` deben guardarse como hash SHA-256.
- Validar que el campo "puesto" no sea nulo.