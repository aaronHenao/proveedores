# Bugs Backlog — Gestión de Proveedores

## Información general
- **Aplicación:** Gestión de Proveedores
- **Equipo:** Equipo 4
- **Fecha:** Mayo 2026

## Escala de severidad
- 🔴 **Crítico** — La app no funciona
- 🟠 **Alto** — Funcionalidad principal afectada
- 🟡 **Medio** — Funcionalidad secundaria afectada
- 🟢 **Bajo** — Problema estético o menor

## Bugs encontrados

| ID | Descripción | Severidad | Estado | Notas |
|----|-------------|-----------|--------|-------|
| BUG01 | Al editar un proveedor, el ícono de sincronización no se actualiza inmediatamente | 🟢 Bajo | Pendiente | Se actualiza al reiniciar |
| BUG02 | Textos muy largos en nombre desbordan el ListTile | 🟡 Medio | Pendiente | Falta overflow en texto |
| BUG03 | Si se pierde conexión durante la sincronización, no siempre muestra el error | 🟠 Alto | Pendiente | Mejorar manejo de errores |

## Bugs resueltos

| ID | Descripción | Severidad | Solución aplicada |
|----|-------------|-----------|-------------------|
| BUG04 | El archivo app_database.g.dart no se generaba | 🔴 Crítico | Se ejecutó build_runner con --delete-conflicting-outputs |