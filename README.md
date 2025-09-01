# GitHub Enterprise + Copilot Demo

A small TypeScript project demonstrating GitHub Enterprise features with Copilot, Azure Boards integration, and security best practices.

## Purpose

This repository showcases:
- GitHub Copilot value in IDE with code generation and testing
- GitHub repository workflows with branch protection and PR reviews
- Azure Boards linking with work item references
- Basic security features: Dependabot, CodeQL, and secret scanning

## Quick Start

```bash
npm ci
npm test
npm run build
```

## Using GitHub Copilot

Try these sample prompts in Copilot Chat:

1. **Generate a function**: "Create a function that calculates the total score for a golf round given an array of hole scores"
2. **Write tests**: "Write comprehensive Jest tests for the computeStrokeIndex function including edge cases"
3. **Refactor code**: "Refactor the scorecard formatting to use a more functional approach with better error handling"

## Azure Boards Integration

To link commits and PRs to Azure Boards work items:
- Include `AB#123` in commit messages (replace 123 with your work item ID)
- The Azure Boards app must be installed at the organization level
- Work item references will appear automatically in linked PRs

Example commit message:
```
feat: add handicap calculation AB#456
```

## Development

- Uses TypeScript with Node.js
- Testing with Jest
- Linting with ESLint
- GitHub Actions for CI/CD

## Demo Flow

See `demo/demo-script.md` for a complete 10-minute presentation script.
