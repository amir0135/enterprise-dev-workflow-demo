# Enterprise Dev Workflow Demo

A deliberately small TypeScript project used to demonstrate what a **well-governed GitHub Enterprise repository** looks like in practice: Copilot in the loop, branch protection, automated security scanning, and Azure Boards traceability — all wired up on a codebase small enough to read in one sitting.

The domain (golf handicap scoring) is intentionally trivial. The point is everything around the code.

## What it demonstrates

| Capability | Where to look |
|---|---|
| CI on every push and PR | [`.github/workflows/ci.yml`](.github/workflows/ci.yml) |
| CodeQL static analysis | [`.github/workflows/codeql.yml`](.github/workflows/codeql.yml) |
| Dependabot + auto-merge for patch updates | [`.github/dependabot.yml`](.github/dependabot.yml), [`dependabot-auto-merge.yml`](.github/workflows/dependabot-auto-merge.yml) |
| Mandatory review routing | [`.github/CODEOWNERS`](.github/CODEOWNERS) |
| Vulnerability disclosure policy | [`SECURITY.md`](SECURITY.md) |
| Branch protection as a script | [`demo/branch-protection.sh`](demo/branch-protection.sh) |
| Copilot-assisted test generation | [`tests/golf.test.ts`](tests/golf.test.ts) |

## The code

[`src/golf.ts`](src/golf.ts) implements golf handicap scoring — the kind of small, rule-dense logic that makes a good Copilot demo because the rules are easy to state and easy to get subtly wrong.

```ts
import { computeStrokeIndex } from './src/golf';

// A 12-handicap player on the 4th-hardest hole receives one stroke
computeStrokeIndex(4, 4, 12);   // → 1
```

Exported types: `HoleInfo`, `ScorecardLine`.

## Quick start

Requires Node.js 18+.

```bash
git clone https://github.com/amir0135/enterprise-dev-workflow-demo.git
cd enterprise-dev-workflow-demo

npm ci
npm test        # Jest
npm run build   # tsc
```

Linting is configured via [`.eslintrc.js`](.eslintrc.js); test config lives in [`jest.config.js`](jest.config.js).

## Running the demo

The [`demo/`](demo/) directory contains the facilitator material:

```bash
./demo/gh-setup.sh            # Create the repo and push initial state
./demo/branch-protection.sh   # Apply branch protection rules via gh CLI
```

[`demo/demo-script.md`](demo/demo-script.md) is the walkthrough — the order to show things in and the talking points for each.

Both scripts require the [GitHub CLI](https://cli.github.com/) authenticated against an account with admin rights on the target repository.

## Azure Boards integration

Commits and PRs reference work items using `AB#<id>` in the message body, which Azure Boards picks up automatically once the GitHub connection is configured. The demo script covers the setup.

## Tech stack

TypeScript · Jest · ESLint · GitHub Actions · CodeQL · Dependabot

## License

MIT — see [LICENSE](LICENSE).
