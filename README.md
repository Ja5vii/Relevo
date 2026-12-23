# Relevo

**Contexto verificable para agentes de código: que lean antes de tocar.**

Relevo hace que tu agente resuma el proyecto en un `CONTEXT_PACK.md` de máximo 120 líneas, para que la siguiente sesión (u otro agente) continúe sin adivinar.

## Qué incluye
| Archivo | Para qué sirve |
|---|---|
| `AGENTS.md` | Reglas que sigue el agente |
| `CONTEXT_PACK.md` | Plantilla del estado del proyecto |
| `scripts/check.sh` | Verificador del formato |
| `LICENSE`, `NOTICE` | Licencia Apache-2.0 y atribución |

## Requisitos
- Git y un shell POSIX (Linux, macOS, WSL o Git Bash en Windows).
- Un agente de código con acceso a los archivos de tu proyecto.

## Instalación
Desde la raíz de tu proyecto (cambia `TU_USUARIO`):

```sh
git clone https://github.com/TU_USUARIO/relevo.git /tmp/relevo
mkdir -p scripts
cp -i /tmp/relevo/AGENTS.md /tmp/relevo/CONTEXT_PACK.md .
cp -i /tmp/relevo/scripts/check.sh scripts/
```

`cp -i` pregunta antes de sobrescribir. Si ya tienes un `AGENTS.md`, responde `n` y añade a mano el contenido del de Relevo.

Si el repo es privado, necesitas tener Git autenticado para clonarlo.

## Uso
Pide a tu agente:

> Sigue AGENTS.md. El slice actual es: <describe el objetivo>.

Si no lee `AGENTS.md` por sí solo, indícaselo. Revisa el resultado antes de darlo por bueno.

## Verificación
```sh
sh scripts/check.sh           # formato: líneas, SPDX y secciones
sh scripts/check.sh --strict  # además, ningún campo PENDIENTE
```

Una plantilla recién instalada pasa el primero y falla el segundo. El verificador no comprueba que los datos sean ciertos: eso se revisa contra las fuentes citadas.

## Flujo de trabajo
1. Define el slice.
2. El agente lee el repo y actualiza el context pack.
3. Ejecutas el verificador y resuelves los pendientes.
4. El agente implementa.
5. Antes de cerrar la sesión, el agente actualiza el pack.

## Problemas frecuentes
- **`no existe CONTEXT_PACK.md`**: ejecuta el verificador desde la raíz del proyecto.
- **`máximo 120`**: resume y enlaza a las fuentes en vez de copiarlas.
- **`quedan campos PENDIENTE`**: aporta la información o confirma que ese punto no aplica.

## Licencia
Apache-2.0. Copyright 2026 J5 Studio & Ja5vii. Ver `LICENSE` y `NOTICE`.
