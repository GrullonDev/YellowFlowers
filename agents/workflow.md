# workflow.md — Amarillas (YellowFlowers): flujo multiagente (Claude + Codex)

> Complementa —no reemplaza— `AGENTS.md` y `agents/agents.md`. Prioridad: instrucciones explícitas del
> mantenedor > `AGENTS.md` > `agents/agents.md` > este archivo. Se mantiene la convención de idioma de
> `agents/agents.md` §1 (textos de interfaz y documentación en español; código, identificadores y commits en inglés).

## Roles
| Rol | Agente |
|---|---|
| Orquestador, arquitectura, reparto de tareas, QA final | Claude Opus (sesión principal) |
| Features, correcciones, documentación y pruebas | Claude Sonnet (subagente `flutter-implementer`) |
| Implementación independiente, ingeniería compleja, análisis, revisión de código | Codex CLI (`codex exec` / `codex review`) |
| QA independiente | `qa-reviewer` (Claude Opus, contexto limpio) o `codex review`; **nunca** quien implementó |

Revisión cruzada: código de Claude → revisión de Codex; código de Codex → `qa-reviewer`.

## Ramas (siguen vigentes agents.md §5.1 y AGENTS.md)
Todo el trabajo sale de `develop` y los PR van a `develop`; los agentes nunca crean ramas desde `main` ni apuntan a `main`.
Los agentes nombran sus ramas `claude/<nombre>` o `codex/<nombre>` (equivalentes de `feature/…`/`fix/…` para agentes,
pedido por el mantenedor el 2026-12-09); las personas siguen usando `feature/…`, `fix/…`, `refactor/…`, `chore/…`.
- **Exclusivo del mantenedor (los agentes nunca lo hacen):** merge de PR o actualización de `develop`/`main`
  (integrar `develop` actualizado en la propia rama del agente sí está permitido, agents.md §5.1), force-push, releases,
  todo lo que toque `main`,
  workflows de release y subidas a tiendas/App Distribution.
- **Solo con autorización explícita del mantenedor:** commits, push y despliegues (`AGENTS.md`, regla 6) y, por regla
  de este flujo, abrir PR. Con autorización, los PR se abren **en borrador** hacia `develop`.

## Trabajo en paralelo
- Un agente = una rama = un **git worktree** aislado: `agent-task <repo> <claude|codex> <slug>` crea
  `~/Developer/.worktrees/YellowFlowers/<agente>-<slug>` y su tarjeta de tarea (`.task.md`). Nunca trabajar en la
  copia principal del mantenedor ni hacer stash/reset sobre ella.
- Tarjeta = objetivo, **archivos que posee el agente**, fuera de alcance, criterios de aceptación, plan de pruebas y
  revisor QA. Sin criterios de aceptación no se empieza. Tras completar el alcance, volver a ejecutar
  `agent-status <repo> --check-overlap` (al crear la tarea solo se ve el alcance de plantilla).
- Dos implementadores no editan los mismos archivos a la vez; el orquestador secuencia el trabajo. Puntos calientes:
  `lib/di/injector.dart`, `lib/main.dart`, `lib/app.dart`, `lib/core/design_system.dart`, `pubspec.yaml`,
  `ios/Podfile.lock`, servicios de notificaciones/Firebase.

## Puerta de QA (antes de cada commit que se vaya a publicar y antes de cada PR)
1. Implementador, según agents.md §5.3: `fvm flutter pub get`, `fvm dart format` en archivos tocados,
   `fvm flutter analyze` (limpio), `fvm flutter test` (toda la suite, incluido `test/widget_test.dart`, que prueba el
   selector de acompañamiento), `fvm flutter build apk --debug` y prueba en dispositivo real del flujo cambiado
   cuando aplique. Un cambio solo documental sigue la excepción de `AGENTS.md` (revisar rutas, comandos, alcance y diff).
2. Revisor independiente: criterios de aceptación; convenciones existentes (las clases `*Bloc` son **ChangeNotifier**,
   no flutter_bloc; DI con GetIt; `Result<T>`/failures); liberación de audio/controladores; estados de carga, vacío,
   éxito y error; tema claro/oscuro, escalado de texto, movimiento reducido, semántica; dedicatorias y fotos fuera de
   analítica/logs; sin secretos; keystore de publicación intacto.
3. Veredicto **APPROVED / CHANGES REQUIRED / BLOCKED** con los comandos realmente ejecutados, registrado primero en la
   tarjeta de tarea (`<worktree>.task.md`, fuera del repositorio, para no alterar el parche revisado); después se copia
   a la descripción del PR y, en un commit posterior también revisado, a `docs/qa-report.md`. Solo lo APPROVED se publica.

## Commits y traspaso
- Conventional Commits según agents.md §5.2; cada agente solo hace commit de su propio trabajo.
- Al terminar o pausar: completar la sección *Handoff* de la tarjeta (indicando «terminado» o «pausado») y añadir la
  entrada correspondiente en `docs/agent-handoff.md` dentro de la misma rama del agente; el PR la resume.

## Recursos (Mac mini M6, 16 GB)
Máximo dos procesos pesados a la vez (emulador, simulador, build de release). Cerrar emuladores y simuladores al
terminar y, si se usó Gradle y existe el wrapper generado por Flutter, ejecutar `(cd android && ./gradlew --stop)`.
