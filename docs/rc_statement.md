# Release Candidate Statement — Gestión de Proveedores

## Información general
- **Aplicación:** Gestión de Proveedores
- **Versión:** 1.0.0
- **Equipo:** Equipo 4
- **Fecha:** Mayo 2026

## ¿Es esta una versión candidata a entrega?

**SÍ — La aplicación puede considerarse una versión candidata a entrega.**

## Justificación

La aplicación cumple con todos los requisitos funcionales mínimos establecidos:

- Crear un nuevo proveedor
- Visualizar la lista de proveedores
- Cambiar el estado (Activo / Inactivo)
- Eliminar un proveedor
- Identificar visualmente si está sincronizado o pendiente
- Acción manual de sincronización
- Mensajes claros de error

## Requisitos técnicos cumplidos

- Arquitectura organizada por responsabilidades
- Persistencia local con Drift + SQLite
- Persistencia remota con Firebase Firestore
- Estrategia de sincronización local → remoto
- Manejo de registros pendientes de sincronización
- Manejo de estados de interfaz (carga, vacío, error, datos)
- Validaciones en formularios
- Manejo controlado de errores

## Bugs pendientes

Los bugs pendientes son de severidad baja o media y no afectan
el funcionamiento principal de la aplicación.

## Conclusión

La versión 1.0.0 está lista para entrega académica.