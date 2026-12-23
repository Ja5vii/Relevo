# Relevo

[English](README.md) · **Español**

**Contexto verificable para agentes de código: que lean antes de tocar.**

Relevo hace que tu agente resuma el proyecto en un `CONTEXT_PACK.md` de máximo 120 líneas, para que la siguiente sesión (u otro agente) continúe sin adivinar.

![Flujo: el agente lee el repo, escribe el context pack y check.sh lo valida](docs/img/sistema.es.png)

## Qué incluye
| Archivo | Para qué sirve |
|---|---|
| `AGENTS.md` | Reglas que sigue el agente |
| `CONTEXT_PACK.md` | Plantilla del estado del proyecto |
| `scripts/check.sh` | Verificador del formato |
| `LICENSE`, `NOTICE` | Licencia Apache-2.0 y atribución |

## Requisitos
- Git.
- Un agente de código con acceso a los archivos de tu proyecto.
- Un shell POSIX para el verificador. En Windows, Git Bash (incluido en Git for Windows) o WSL.

## Instalación
Ejecuta los comandos desde la raíz de tu proyecto y cambia `TU_USUARIO`.

### Linux y macOS
```sh
git clone https://github.com/TU_USUARIO/relevo.git /tmp/relevo
mkdir -p scripts
cp -i /tmp/relevo/AGENTS.md /tmp/relevo/CONTEXT_PACK.md .
cp -i /tmp/relevo/scripts/check.sh scripts/
```

### Windows (PowerShell)
```powershell
git clone https://github.com/TU_USUARIO/relevo.git "$env:TEMP\relevo"
New-Item -ItemType Directory -Force scripts | Out-Null
foreach ($f in "AGENTS.md", "CONTEXT_PACK.md", "scripts\check.sh") {
  if (Test-Path $f) { Write-Host "Ya existe, no se copia: $f" }
  else { Copy-Item "$env:TEMP\relevo\$f" $f }
}
```
Para verificar, abre Git Bash en la carpeta del proyecto.

En los tres sistemas: si ya tienes un `AGENTS.md`, no lo sobrescribas; añade a mano el contenido del de Relevo. Si el repo es privado, Git debe estar autenticado.

## Uso
Pide a tu agente:

> Sigue AGENTS.md. El slice actual es: <describe el objetivo>.

Si no lee `AGENTS.md` por sí solo, indícaselo. Revisa el resultado antes de darlo por bueno.

## Verificación
```sh
sh scripts/check.sh           # formato: líneas, SPDX y secciones
sh scripts/check.sh --strict  # además, ningún campo PENDING
```

![Salida del verificador: modo normal correcto, modo estricto con pendientes](docs/img/verificacion.es.png)

*Imagen generada a partir de la salida real en Linux.*

Una plantilla recién instalada pasa el primero y falla el segundo. El verificador no comprueba que los datos sean ciertos: eso se revisa contra las fuentes citadas.

## Flujo de trabajo
1. Define el slice.
2. El agente lee el repo y actualiza el context pack.
3. Ejecutas el verificador y resuelves los pendientes.
4. El agente implementa.
5. Antes de cerrar la sesión, el agente actualiza el pack.

## Problemas frecuentes
- **`CONTEXT_PACK.md not found`**: ejecuta el verificador desde la raíz del proyecto.
- **`max 120`**: resume y enlaza a las fuentes en vez de copiarlas.
- **`PENDING fields remain`**: aporta la información o confirma que ese punto no aplica.

## Licencia
Apache-2.0. Copyright 2026 J5 Studio & Ja5vii. Ver `LICENSE` y `NOTICE`.
