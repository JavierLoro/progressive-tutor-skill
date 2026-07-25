# 🎓 Progressive Tutor

A collection of Claude skills that turn any programming project into a progressive learning environment.

| Skill | What it does | Optional? |
|-------|--------------|-----------|
| **[progressive-tutor](skills/progressive-tutor/SKILL.md)** | Claude acts as a tutor: explains each concept *before* it is applied and guides you to implement it yourself. | Core skill |
| **[learning-comments](skills/learning-comments/SKILL.md)** | Annotates the code with `📚 LEARN:` comments *after* it works, so the codebase becomes study material. | Yes — install it only if you want your files annotated |

They are designed to complement each other (teach before, annotate after), but each works on its own. Install one, the other, or both.

---

## progressive-tutor

Claude acts as a **tutor**, not an implementer. It explains each concept before applying it, guides the user to implement things themselves, and adapts the explanation depth to the topic's complexity.

- **Explain before implementing**: before writing code, Claude explains the concept — what it is, why it's used, how it fits with what's already been learned.
- **Guide, don't solve**: provides step-by-step instructions, pseudocode, and minimal snippets. No complete copy-paste code blocks.
- **Adaptive depth**: simple concepts get brief explanations; complex ones get analogies, mental models, and detailed breakdowns.
- **Help when stuck**: asks what you've tried, identifies the confusion point, and guides with progressive hints.
- **Architecture guidance**: presents options with their trade-offs without pushing toward any specific choice, so the user decides with their own informed judgment.
- **Progress tracking**: keeps a thread of what's been learned during the conversation to connect concepts and avoid repetition.

### Activation

It activates automatically when Claude detects learning intent — "teach me how to...", "I want to understand how...", "explain step by step", "guide me to...", "I'm learning", "don't give me the code, help me do it" — or when the user says they're a beginner or starting a project from scratch with the intent to understand it.

### Direct implementation mode

If at any point you need Claude to implement directly, just ask ("give me the code", "do it for me", "implement this"). Claude will implement it, then recap what the code does and why so you don't lose the learning thread.

---

## learning-comments (optional)

Annotates code with pedagogical comments once it has been verified, so that rereading the project weeks later reconstructs the *why*. Every note carries a `📚 LEARN:` prefix, which makes them distinctive, greppable and easy to strip.

```ts
// 📚 LEARN: extends Error — we reuse the native error (message, stack, caught by
//    try/catch) and only add statusCode. We are not reinventing what an error is.
export class AppError extends Error {
  // 📚 LEARN: parameter property — "public statusCode" declares and assigns in one gesture.
  constructor(public statusCode: number, message: string) {
    super(message)
  }
}
```

### ⚠️ What installing it implies

This one changes Claude's behaviour on your files, so decide deliberately:

- **Claude will edit your code by default.** After verifying something works, it adds the comments itself and tells you what it annotated. If you'd rather review first, say *"just propose them"* or *"don't touch my code"* and it will show the notes for you to paste, for the rest of the session.
- **Your diffs get noisier.** Commits will mix logic with learning notes. Fine for a personal learning repo; consider whether it's fine for a repo you share.
- **The `📚 LEARN:` prefix ends up in your source.** Removing it later is a `grep -rn "LEARN:"` away, but it *is* in the files.
- **It only fires in a learning context** — when you say you're learning, when progressive-tutor is in play, or when you explicitly ask for annotations. It is not meant to run on ordinary code review or production work. If you do professional work in the same Claude install, keep that in mind.
- **It works without progressive-tutor.** If you only want an annotated codebase to study from, install this one alone.

---

## Installation

### Option 1: `.skill` files

1. Download the `.skill` file(s) you want from the [Releases](../../releases) section.
2. Drag them into your Claude project, or install them following the skills documentation.

### Option 2: Manual

```bash
git clone https://github.com/your-username/progressive-tutor.git
```

Copy the skill directories you want into your skills folder (`~/.claude/skills/` for a global install, or `.claude/skills/` inside a project):

```bash
cp -r skills/progressive-tutor ~/.claude/skills/
cp -r skills/learning-comments ~/.claude/skills/   # optional
```

### Building the packages yourself

`.skill` files are not committed; they're built from `skills/` into `dist/`:

```bash
./build.sh          # macOS / Linux (needs `zip`)
./build.ps1         # Windows PowerShell
```

## Usage examples

| Scenario | What the skills do |
|----------|-------------------|
| Starting a project from scratch | Explains fundamentals, guides setup step by step |
| Defining the architecture | Guides one decision at a time, presents options without pushing |
| Learning a new framework | Explains the mental model before touching code |
| Fixing an error | Asks what you tried, gives progressive hints |
| Just got something working | *(learning-comments)* annotates why it's built that way |

## Language

The skills respond in whatever language the user is using.

## License

MIT

---

# 🎓 Tutor Progresivo

Una colección de skills para Claude que convierten cualquier proyecto de programación en un entorno de aprendizaje progresivo.

| Skill | Qué hace | ¿Opcional? |
|-------|----------|------------|
| **[progressive-tutor](skills/progressive-tutor/SKILL.md)** | Claude actúa como tutor: explica cada concepto *antes* de aplicarlo y te guía para que lo implementes tú. | Skill principal |
| **[learning-comments](skills/learning-comments/SKILL.md)** | Anota el código con comentarios `📚 LEARN:` *después* de que funciona, para que el proyecto sea material de estudio. | Sí — instálala solo si quieres que se anoten tus archivos |

Están diseñadas para complementarse (enseñar antes, anotar después), pero cada una funciona por su cuenta. Instala una, la otra, o las dos.

---

## progressive-tutor

Claude actúa como **tutor**, no como implementador. Explica cada concepto antes de aplicarlo, guía al usuario para que implemente por sí mismo, y adapta el nivel de explicación a la complejidad del tema.

- **Explicar antes de implementar**: antes de escribir código, Claude explica el concepto — qué es, por qué se usa, cómo encaja con lo ya aprendido.
- **Guiar, no resolver**: da instrucciones paso a paso, pseudocódigo y fragmentos mínimos. No da bloques de código completos para copiar y pegar.
- **Profundidad adaptativa**: conceptos simples reciben explicaciones breves; conceptos complejos reciben analogías, modelos mentales y desgloses detallados.
- **Ayudar cuando te atascas**: pregunta qué has intentado, identifica el punto de confusión y guía con pistas progresivas.
- **Guía de arquitectura**: presenta opciones con sus trade-offs sin presionar hacia ninguna elección específica, para que el usuario decida con criterio propio.
- **Seguimiento del progreso**: mantiene un hilo de lo aprendido durante la conversación para conectar conceptos y no repetir explicaciones.

### Activación

Se activa automáticamente cuando Claude detecta intención de aprendizaje — "enséñame a...", "quiero entender cómo...", "explícame paso a paso", "guíame para...", "estoy aprendiendo", "no me des el código, ayúdame a hacerlo" — o cuando el usuario indica que es principiante o que empieza un proyecto desde cero con intención de entenderlo.

### Modo implementación directa

Si en algún momento necesitas que Claude implemente directamente, pídelo ("dame el código", "hazlo tú", "implementa esto"). Claude lo implementará y después recapitulará qué hace el código y por qué, para que no pierdas el hilo.

---

## learning-comments (opcional)

Anota el código con comentarios pedagógicos una vez verificado, para que releer el proyecto semanas después permita reconstruir el *porqué*. Cada nota lleva el prefijo `📚 LEARN:`, lo que las hace distintivas, greppables y fáciles de eliminar.

```ts
// 📚 LEARN: extends Error — reutilizamos el error nativo (message, stack, lo detecta
//    try/catch) y solo le añadimos statusCode. No reinventamos qué es un error.
export class AppError extends Error {
  // 📚 LEARN: parameter property — "public statusCode" declara y asigna en un gesto.
  constructor(public statusCode: number, message: string) {
    super(message)
  }
}
```

### ⚠️ Qué implica instalarla

Esta cambia el comportamiento de Claude sobre tus archivos, así que decídelo a conciencia:

- **Claude editará tu código por defecto.** Tras verificar que algo funciona, añade él mismo los comentarios y te dice qué anotó. Si prefieres revisarlos antes, di *"solo propónmelos"* o *"no toques mi código"* y te los mostrará para que los pegues tú, durante el resto de la sesión.
- **Tus diffs serán más ruidosos.** Los commits mezclarán lógica con notas de aprendizaje. Perfecto en un repo personal de aprendizaje; valora si lo es en uno compartido.
- **El prefijo `📚 LEARN:` acaba en tu código fuente.** Quitarlo después es un `grep -rn "LEARN:"`, pero *está* en los archivos.
- **Solo se activa en contexto de aprendizaje** — cuando dices que estás aprendiendo, cuando progressive-tutor está en juego, o cuando pides anotaciones explícitamente. No está pensada para revisión de código ordinaria ni trabajo de producción. Si usas el mismo Claude para trabajo profesional, tenlo presente.
- **Funciona sin progressive-tutor.** Si solo quieres un código anotado del que estudiar, instala esta sola.

---

## Instalación

### Opción 1: Archivos `.skill`

1. Descarga el/los `.skill` que quieras de la sección [Releases](../../releases).
2. Arrástralos a tu proyecto de Claude, o instálalos según la documentación de skills.

### Opción 2: Manual

```bash
git clone https://github.com/tu-usuario/progressive-tutor.git
```

Copia los directorios de las skills que quieras a tu carpeta de skills (`~/.claude/skills/` para instalación global, o `.claude/skills/` dentro de un proyecto):

```bash
cp -r skills/progressive-tutor ~/.claude/skills/
cp -r skills/learning-comments ~/.claude/skills/   # opcional
```

### Construir los paquetes tú mismo

Los `.skill` no se versionan; se construyen desde `skills/` hacia `dist/`:

```bash
./build.sh          # macOS / Linux (necesita `zip`)
./build.ps1         # Windows PowerShell
```

## Ejemplos de Uso

| Escenario | Qué hacen las skills |
|-----------|----------------------|
| Empezar un proyecto desde cero | Explica los fundamentos, guía la configuración paso a paso |
| Definir la arquitectura | Guía una decisión a la vez, presenta opciones sin presionar |
| Aprender un framework nuevo | Explica el modelo mental antes de tocar código |
| Resolver un error | Pregunta qué intentaste, da pistas progresivas |
| Acabas de hacer que algo funcione | *(learning-comments)* anota por qué está construido así |

## Idioma

Las skills responden en el idioma que use el usuario.

## Licencia

MIT
