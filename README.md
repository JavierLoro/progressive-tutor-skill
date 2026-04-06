# 🎓 Progressive Tutor

A Claude skill that turns any programming project into a progressive learning environment.

Claude acts as a **tutor**, not an implementer. It explains each concept before applying it, guides the user to implement things themselves, and adapts the explanation depth to the topic's complexity.

## What Does It Do?

- **Explain before implementing**: before writing code, Claude explains the concept — what it is, why it's used, how it fits with what's already been learned.
- **Guide, don't solve**: provides step-by-step instructions, pseudocode, and minimal snippets. No complete copy-paste code blocks.
- **Adaptive depth**: simple concepts get brief explanations; complex ones get analogies, mental models, and detailed breakdowns.
- **Help when stuck**: asks what you've tried, identifies the confusion point, and guides with progressive hints.
- **Architecture guidance**: presents options with their trade-offs without pushing toward any specific choice, so the user decides with their own informed judgment.
- **Progress tracking**: keeps a thread of what's been learned during the conversation to connect concepts and avoid repetition.

## Installation

### Option 1: `.skill` File

1. Download `progressive-tutor.skill` from the [Releases](../../releases) section.
2. Drag it into your Claude project or install it following the skills documentation.

### Option 2: Manual

1. Clone this repository:
   ```bash
   git clone https://github.com/your-username/progressive-tutor.git
   ```
2. Copy `SKILL.md` to your project's skills directory.

## Usage

The skill activates automatically when Claude detects learning intent. Phrases like:

- "Teach me how to..."
- "I want to understand how..."
- "Explain step by step..."
- "Guide me to..."
- "I'm learning..."
- "Don't give me the code, help me do it"

It also activates when the user indicates they're a beginner or starting a project from scratch with the intent to understand it.

### Direct Implementation Mode

If at any point you need Claude to implement directly, just ask:

- "Give me the code"
- "Do it for me"
- "Implement this"

Claude will implement what's requested, but will then recap explaining what the code does and why, so you don't lose the learning thread.

## Usage Examples

| Scenario | What the Skill Does |
|----------|-------------------|
| Starting a project from scratch | Explains fundamentals, guides setup step by step |
| Defining the architecture | Guides one decision at a time, presents options without pushing |
| Learning a new framework | Explains the mental model before touching code |
| Fixing an error | Asks what you tried, gives progressive hints |
| Dockerizing a project | Explains containers, images, and compose before creating files |

## Language

The skill responds in whatever language the user is using.

## License

MIT

---

# 🎓 Tutor Progresivo

Una skill para Claude que convierte cualquier proyecto de programación en un entorno de aprendizaje progresivo.

Claude actúa como **tutor**, no como implementador. Explica cada concepto antes de aplicarlo, guía al usuario para que implemente por sí mismo, y adapta el nivel de explicación a la complejidad del tema.

## ¿Qué Hace?

- **Explicar antes de implementar**: antes de escribir código, Claude explica el concepto — qué es, por qué se usa, cómo encaja con lo ya aprendido.
- **Guiar, no resolver**: da instrucciones paso a paso, pseudocódigo y fragmentos mínimos. No da bloques de código completos para copiar y pegar.
- **Profundidad adaptativa**: conceptos simples reciben explicaciones breves; conceptos complejos reciben analogías, modelos mentales y desgloses detallados.
- **Ayudar cuando te atascas**: pregunta qué has intentado, identifica el punto de confusión y guía con pistas progresivas.
- **Guía de arquitectura**: presenta opciones con sus trade-offs sin presionar hacia ninguna elección específica, para que el usuario decida con criterio propio.
- **Seguimiento del progreso**: mantiene un hilo de lo aprendido durante la conversación para conectar conceptos y no repetir explicaciones.

## Instalación

### Opción 1: Archivo `.skill`

1. Descarga `progressive-tutor.skill` de la sección [Releases](../../releases).
2. Arrástralo a tu proyecto de Claude o instálalo según la documentación de skills.

### Opción 2: Manual

1. Clona este repositorio:
   ```bash
   git clone https://github.com/tu-usuario/progressive-tutor.git
   ```
2. Copia `SKILL.md` al directorio de skills de tu proyecto.

## Uso

La skill se activa automáticamente cuando Claude detecta intención de aprendizaje. Frases como:

- "Enséñame a..."
- "Quiero entender cómo..."
- "Explícame paso a paso..."
- "Guíame para..."
- "Estoy aprendiendo..."
- "No me des el código, ayúdame a hacerlo"

También se activa cuando el usuario indica que es principiante o que está empezando un proyecto desde cero con intención de entenderlo.

### Modo Implementación Directa

Si en algún momento necesitas que Claude implemente directamente, simplemente pídelo:

- "Dame el código"
- "Hazlo tú"
- "Implementa esto"

Claude implementará lo pedido, pero después recapitulará explicando qué hace el código y por qué, para que no pierdas el hilo de aprendizaje.

## Ejemplos de Uso

| Escenario | Qué Hace la Skill |
|-----------|-------------------|
| Empezar un proyecto desde cero | Explica los fundamentos, guía la configuración paso a paso |
| Definir la arquitectura | Guía una decisión a la vez, presenta opciones sin presionar |
| Aprender un framework nuevo | Explica el modelo mental antes de tocar código |
| Resolver un error | Pregunta qué intentaste, da pistas progresivas |
| Dockerizar un proyecto | Explica contenedores, imágenes y compose antes de crear archivos |

## Idioma

La skill responde en el idioma que use el usuario.

## Licencia

MIT
