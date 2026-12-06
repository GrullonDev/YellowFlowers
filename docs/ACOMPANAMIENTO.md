# Acompañamiento en Amarillas: alcance y salida a producción

## Propósito

Amarillas ofrece compañía cotidiana y actividades breves de bienestar, no diagnóstico, tratamiento ni prevención clínica. Una visita omitida, una hora de uso o un ánimo difícil no significan depresión. El lenguaje debe validar lo que la persona elige contar, no prometer seguridad o mejoría ni presionar para volver.

## Primer lote

- El check-in del jardín muestra las mismas opciones para Hombre, Mujer y Prefiero no decir. El nombre es opcional y los mensajes también funcionan sin él.
- Se puede elegir qué gesto ver primero: una pausa, colorear o escuchar música. La preferencia vive en el dispositivo y se puede quitar sin borrar el historial.
- Se retiran las interfaces sin uso para enviar la emoción a Analytics y copiar su historial a Firestore. Esto no altera el resto de Firebase ni elimina datos que pudieran existir remotamente.
- No se agregan dependencias, permisos ni recursos empaquetados. No se cambia el ciclo ni las dedicatorias en este lote.

No se cambian los índices de `DailyMood` ni las claves existentes de los check-ins. La preferencia nueva guarda solo un identificador de actividad. La arquitectura sigue por funcionalidades: modelo y datos de jardín, presentación existente, SharedPreferences y GetIt; sin cambiar Provider/ChangeNotifier ni agregar un backend.

## Siguientes lotes, en orden

1. **Control del usuario.** Introducir una pantalla «Tu espacio» sin exigir género: nombre opcional, tono a elección, acceso al historial y opción clara para borrarlo. El jardín y los regalos deben funcionar sin completar el check-in. Mover la solicitud de notificaciones al momento en que la persona activa un recordatorio; ofrecer silencio y no usar mensajes que castiguen perder una racha.
2. **Sugerencias con permiso expreso.** Conservar primero las preferencias elegidas. Si se ofrece aprender de la interacción, usar solo acciones dentro de Amarillas, con historial breve en el dispositivo, explicación visible, opción de apagar y reiniciar, y sin deducir emociones por frecuencia, duración u horario. No usar sensores, datos de otras apps ni accesibilidad para rastrear el uso del teléfono. No guardar estados de ánimo en telemetría ni añadir un modelo de IA al binario.
3. **Validación de release.** Implementación y QA con revisores distintos. Conservar commits separados por lote, validar desde una rama de trabajo de `develop` y registrar el SHA aprobado. No cambiar versión, firmar con claves nuevas, subir builds ni activar el workflow de publicación para probar el cambio.

## Criterios para aprobar la candidata

| Área | Evidencia requerida |
| --- | --- |
| Experiencia | En iPhone y Android: onboarding omitible, acceso a todas las emociones, día difícil sin presión, persistencia y borrado, uso sin Internet, permisos rechazados, modo oscuro, texto grande, lector de pantalla y movimiento reducido. Verificar también regalos, racha y mandalas tras actualizar desde la versión anterior. |
| Privacidad | Comprobar que ningún payload, log, notificación visible en pantalla bloqueada ni evento de telemetría incluya nombre, ánimo, dedicatorias o foto sin la acción explícita correspondiente. Contrastar App Privacy, Data safety y el formulario de salud de Play Console con la funcionalidad real. Los textos de ayuda no deben afirmar resultados clínicos. |
| Peso | Comparar la versión base y la candidata con el mismo Flutter, firma y perfiles de dispositivo: tamaño de descarga del AAB por dispositivo con [bundletool](https://developer.android.com/tools/bundletool) y App Thinning para [iOS](https://developer.apple.com/documentation/xcode/reducing-your-app-s-size). Objetivo para esta fase: sin dependencias ni medios nuevos; investigar cualquier crecimiento medido antes de aceptar. El tamaño del repositorio y el IPA sin thinning no son la métrica de descarga. |
| Salida de tiendas | Mantener identificadores y firmas actuales. Solo con aprobación: candidata en Internal Testing y TestFlight, QA físico y luego decisión de promoción. Ver [RELEASE.md](RELEASE.md); unir a `main` con cambio de versión puede disparar subidas. |

Referencias oficiales: [privacidad en App Review](https://developer.apple.com/app-store/review/guidelines/#privacy) y [declaración de apps de salud en Google Play](https://support.google.com/googleplay/android-developer/answer/14738291).
