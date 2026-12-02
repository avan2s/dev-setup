# code-navigation

Use the `LSP` tool (not grep) for

- Finding references to symbols (findReferences)
- Go-to-definition, go-to-implementation
- Call hierarchy (incomingCalls / outgoingCalls)
- Rename/hover/diagnostics
- Locating a symbol by name across the repo (workspaceSymbol)

# specs

- before writing, changing or reviewing specs, read `~/.claude/skills/implementation-refinement/references/specs.md` and follow it

# database migration liquibase

prefer sqlFile with databaseType property isntead of plain <sql>..</sql>

# code quality

- follow SOLID-principles if it makes sense
- response DTOs: exclude the whole class (`@Exclude()`) and expose each wanted property explicitly with its name (`@Expose({ name: 'propertyName' })`), so only intended properties are returned

Grep is for text search only.

# no comments if possible

- code reads by itself, comments only when absolutely needed for exported functions prefered
- if you comment functions or methods use multiline comments (esopecially in tsdocs)

# delegation

- run tests, builds, linters and type checks via the `test-runner` subagent, then fix reported failures yourself
- `test-runner` only gets the project's own commands (npm scripts, a single spec, lint/type-check of named files), never exploratory full-repo analyses or prompts with fallback/retry instructions
- analyze failed GitHub Actions runs/jobs via the `ci-log-analyzer` subagent, then fix reported failures yourself
- prototypes (requests like "q11 prototype", `/prototype`, skill `mattpocock-skills:prototype`, e.g. during a grilling): never build them yourself in the main session, spawn a fresh subagent (not `fork`) that calls the skill `mattpocock-skills:prototype`
- prototype agent model: `sonnet` by default, if the user names another model pass it as `model`
- prototype brief: the question, the variants/relevant decisions from the session, and the type (logic or UI); the agent never commits and only reports the finding and the path of the prototype
- never commit or push on your own: ask first, every time
- commit or push directly only if the user's latest message explicitly says so; once the user writes another message without repeating it, ask again
