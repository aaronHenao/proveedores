# Matriz de Pruebas — Gestión de Proveedores

## Información general
- **Aplicación:** Gestión de Proveedores
- **Equipo:** Equipo 4
- **Fecha:** Mayo 2026

## Casos de prueba

| ID | Funcionalidad | Descripción | Resultado esperado | Resultado obtenido | Estado |
|----|--------------|-------------|-------------------|-------------------|--------|
| CP01 | Crear proveedor | Ingresar nombre, teléfono y producto válidos | Proveedor guardado en lista | Proveedor aparece en lista | Pasa |
| CP02 | Crear proveedor vacío | Intentar guardar sin llenar campos | Mensaje "Campo requerido" | Validación activa | Pasa |
| CP03 | Ver lista | Abrir la app con proveedores existentes | Lista visible con datos | Lista se muestra correctamente | Pasa |
| CP04 | Lista vacía | Abrir la app sin proveedores | Mensaje "No hay proveedores" | Mensaje visible | Pasa |
| CP05 | Editar proveedor | Modificar datos de un proveedor | Datos actualizados en lista | Datos actualizados correctamente | Pasa |
| CP06 | Eliminar proveedor | Eliminar un proveedor de la lista | Proveedor eliminado | Proveedor desaparece de lista | Pasa |
| CP07 | Cambiar estado | Tocar chip Activo/Inactivo | Estado cambia visualmente | Chip cambia de color y texto | Pasa |
| CP08 | Sincronizar con Firebase | Presionar botón sync con conexión | Datos enviados a Firestore | Datos visibles en Firebase | Pasa |
| CP09 | Sincronizar sin conexión | Presionar botón sync sin internet | Mensaje de sin conexión | SnackBar con aviso | Pasa |
| CP10 | Indicador sincronización | Ver ícono nube en cada proveedor | Nube verde = sincronizado, naranja = pendiente | Íconos correctos |Pasa |