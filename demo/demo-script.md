# GitHub Enterprise + Copilot Demo Script

**Total Time: 10 minutes**  
**Audience: Customer showcase for GitHub Enterprise + Copilot rollout**

## Pre-Demo Setup (2 minutes before demo)
1. Have VS Code open with this repository
2. Have GitHub repo page open in browser
3. Ensure GitHub Copilot is enabled in VS Code
4. Have a terminal ready

---

## **Part 1: Copilot in IDE (3 minutes)**

### Step 1: Create Feature Branch (30 seconds)
```bash
git checkout -b feature/add-scoring-helper
```

### Step 2: Use Copilot Chat for Code Generation (1.5 minutes)
Open Copilot Chat and try this prompt:
```
Add a function called `calculateScoreToPar` to golf.ts that takes a player's score and the hole's par, then returns "Eagle", "Birdie", "Par", "Bogey", "Double Bogey", or "Triple Bogey+" based on the difference.
```

**Demo talking points while Copilot generates:**
- "Notice how Copilot understands the context of our golf scoring system"
- "It's generating code that fits our existing patterns and TypeScript types"
- "This accelerates development by handling boilerplate while I focus on business logic"

### Step 3: Use Copilot for Test Generation (1 minute)
In Copilot Chat, ask:
```
Write comprehensive Jest tests for the new calculateScoreToPar function, including edge cases
```

**Demo talking points:**
- "Copilot can generate comprehensive test cases including edge cases I might miss"
- "This improves code quality and test coverage automatically"

---

## **Part 2: GitHub Repository Flow (4 minutes)**

### Step 4: Commit with Azure Boards Link (30 seconds)
```bash
git add .
git commit -m "feat: add score-to-par calculation helper AB#123"
git push origin feature/add-scoring-helper
```

**Demo talking points:**
- "Notice the `AB#123` in the commit message - this links to Azure Boards work item"
- "The Azure Boards app automatically creates bidirectional links"

### Step 5: Create Pull Request (1 minute)
1. Go to GitHub repository
2. Click "Compare & pull request"
3. Add description: "Adds score-to-par helper function. Resolves AB#123"
4. Create pull request

**Demo talking points:**
- "Pull request is automatically created from the pushed branch"
- "Required reviews and status checks are enforced by branch protection"
- "Code owners are automatically requested for review"

### Step 6: Show GitHub Security Features (1.5 minutes)
Navigate through the repository to show:

1. **Security tab → Dependabot alerts**
   - "Dependabot automatically scans for vulnerable dependencies"
   - "Creates PRs with security updates and auto-merges safe ones"

2. **Security tab → Code scanning**
   - "CodeQL analysis runs on every push and weekly"
   - "Finds security vulnerabilities and code quality issues"

3. **Settings → Security & analysis**
   - "Secret scanning prevents credentials from being committed"
   - "Push protection blocks commits with detected secrets"

### Step 7: Use Copilot on PR (1 minute)
In the PR description or comments, use Copilot Chat:
```
Explain what this code change does and suggest any additional test cases we should consider
```

**Demo talking points:**
- "Copilot can help with PR reviews and documentation"
- "Assists both authors and reviewers in understanding changes"

---

## **Part 3: Integration & Security (2.5 minutes)**

### Step 8: Show CI/CD Pipeline (1 minute)
1. Click on "Actions" tab
2. Show the running/completed workflow
3. Click into a workflow run to show:
   - TypeScript compilation
   - Jest test execution
   - Test result artifacts
   - Coverage reports

**Demo talking points:**
- "GitHub Actions automatically run tests and builds on every push"
- "Test results are uploaded as artifacts for historical tracking"
- "Branch protection requires these checks to pass before merging"

### Step 9: Azure Boards Integration (1 minute)
1. Go to Azure Boards (if available) or explain the flow:
   - "Work items show linked commits and PRs"
   - "Development progress is visible in project management"
   - "Automatic state transitions when PRs are merged"

**Demo talking points:**
- "Seamless integration between development and project management"
- "Stakeholders can track development progress without switching tools"

### Step 10: Merge and Clean Up (30 seconds)
1. Merge the pull request (if checks pass)
2. Delete the feature branch
3. Show that main branch is updated

**Demo talking points:**
- "Clean merge process with all safeguards in place"
- "Automatic cleanup of feature branches"

---

## **Part 4: Value Summary (30 seconds)**

### Key Value Points to Emphasize:
1. **Developer Productivity**: "Copilot accelerates coding by 30-55% based on GitHub's data"
2. **Code Quality**: "Automated testing, security scanning, and consistent review processes"
3. **Compliance**: "Built-in security controls and audit trails for enterprise requirements"
4. **Integration**: "Seamless workflow from planning in Azure Boards to deployment"

### Next Steps:
- "This demonstrates the foundation for your GitHub Enterprise rollout"
- "We can configure similar workflows for your team's specific needs"
- "Branch protection rules and security features scale across all repositories"

---

## **Backup Demos** (if extra time)

### Additional Copilot Features:
- Code refactoring: "Refactor this function to use more functional programming patterns"
- Documentation: "Generate JSDoc comments for all functions in this file"
- Bug fixing: "This test is failing, help me debug the issue"

### Security Deep Dive:
- Show example Dependabot PR
- Demonstrate secret scanning detection
- Walk through CodeQL security findings

---

## **Demo Environment Requirements**
- GitHub repository with branch protection enabled
- Azure Boards app installed (organization level)
- GitHub Copilot subscription active
- Repository with example vulnerabilities for security demo (optional)
