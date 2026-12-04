# Tienda Online Adan — marketplace en desarrollo

El repositorio actual es una web estática servida desde GitHub Pages; no tiene `package.json` ni framework. Supabase brinda Auth, Postgres, Storage y Realtime. La clave publishable es pública; nunca publicar una clave `secret` o `service_role`.

## Base de datos

`supabase/migrations/202612040001_marketplace_foundation.sql` crea el esquema inicial de perfiles, categorías, productos, fotos, favoritos, conversaciones, mensajes, carrito, pedidos, envíos, notificaciones y reportes, con RLS. Ejecutar el archivo en Supabase SQL Editor. Está preparado para proyectos nuevos; si ya ejecutaste una versión anterior con error, revisa el resultado en SQL Editor antes de volver a ejecutar.

Configura Supabase Auth con proveedor de correo y URLs de retorno de GitHub Pages. No uses auth anónimo para cuentas permanentes. El bucket de fotos de productos es público; las fotos de perfil son privadas. La ubicación debe ser aproximada (ciudad/provincia), nunca una dirección exacta.

## Estado real

La migración es la base de datos, no implementa por sí sola pantallas frontend. El `index.html` existente es un MVP anterior de anuncios y debe migrarse a este esquema para poder usar las nuevas tablas. Registro, perfiles editables, publicación basada en `products`, filtros, favoritos, chat, carrito/pedidos y panel de ventas todavía requieren implementación e integración en frontend.

No hay backend de pagos, integración de tarifas/seguimiento de transportistas ni panel administrativo terminado. La función SQL de pedido crea una solicitud pendiente y nunca declara un pago como exitoso. El acceso de moderación usa `app_metadata.role` administrado desde un entorno confiable, nunca metadata editable por el usuario.

Prueba las migraciones primero en un proyecto de desarrollo. Revisa RLS y políticas antes de permitir datos reales. No se puede afirmar que la aplicación esté lista para producción hasta integrar y probar cada flujo.
