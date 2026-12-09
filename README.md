# Mi agenda

Web personal para organizar el día a día: panel **Hoy**, agenda con calendario, recordatorios (con repetición), tareas con prioridad, hábitos por días y horas, metas con barra de progreso, listas, proyectos, bloc de notas y finanzas con presupuesto. Incluye búsqueda global y modo oscuro.

Es una página estática (`index.html`) que guarda los datos en **Supabase** con tu usuario (correo y contraseña). Cada persona solo ve sus propios datos gracias a las políticas RLS de `supabase/schema.sql`.

## Puesta en marcha

1. En Supabase, ejecuta `supabase/schema.sql` (ya aplicado si lo hizo Claude).
2. Rellena `config.js` con la URL del proyecto y la clave *publishable* (o *anon*). Esa clave es pública por diseño.
3. Publica con GitHub Pages: *Settings → Pages → Deploy from a branch → main / (root)*.
4. En Supabase, *Authentication → URL Configuration*, pon como *Site URL* la dirección de GitHub Pages para que los enlaces de confirmación de correo vuelvan a la web.

Sin `config.js` rellenado la app funciona igual, pero guarda los datos solo en el navegador.
