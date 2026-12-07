# Propuestas

Documento para dejar apuntadas decisiones o cambios pendientes de definir.

## Reemplazo de `ORGANIZATION_ADMIN`

### Contexto

- `PLATFORM_ADMIN` (global, interno): no realiza operaciones normales del producto. Solo existe como cuenta de respaldo para fallos críticos o cuando necesitemos acceso interno a la aplicación.
- `ORGANIZATION_ADMIN` es el administrador del tenant: se crea cuando el usuario crea la organización (flujo de alta/onboarding). Gestiona la organización e invita a `MANAGER` y `TECHNICIAN` (y `CLIENT` si aplica).
- Regla de negocio prevista: **solo 1 `ORGANIZATION_ADMIN` por organización**.

### Problema a resolver más adelante

Si solo existe un `ORGANIZATION_ADMIN` por organización, hay riesgo de bloqueo operativo cuando esa persona deja la empresa, pierde acceso o necesita ser sustituida.

### Caso a contemplar

- **Reemplazo/traspaso de admin**: debe existir un mecanismo excepcional (vía `PLATFORM_ADMIN`, como acción de soporte/break-glass) para sustituir al `ORGANIZATION_ADMIN` de una organización por otro usuario.
- La operación debe ser excepcional y auditada (quién la hizo, cuándo y a quién afectó).
- No debe hacerse mediante invitación normal, para evitar elevar permisos por error.

### Opciones a evaluar (futuro)

1. **Reasignación por `PLATFORM_ADMIN`**: endpoint/acción interna que cambia el rol del admin actual y asigna `ORGANIZATION_ADMIN` al nuevo usuario dentro de la misma organización.
2. **Flujo de traspaso**: el admin actual propone sustituto y `PLATFORM_ADMIN` confirma (más control, más complejidad).
3. **Permitir más de un `ORGANIZATION_ADMIN`**: reduce el riesgo de bloqueo, pero cambia la regla de "solo uno" y habría que revisar permisos/UX.

### Decisión actual

- Mantener la regla de **1 `ORGANIZATION_ADMIN` por organización**.
- El mecanismo de reemplazo **se define más adelante**.
- Mientras tanto, la garantía se reforzará en BD con un índice único parcial (`users.organization_id` cuando `role = 'ORGANIZATION_ADMIN'`).
