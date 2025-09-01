#!/bin/bash

# GitHub Repository Setup Script
# Creates a new GitHub repository from the current folder and configures it for demo
#
# Prerequisites:
# - GitHub CLI (gh) installed and authenticated
# - Current directory should be the root of your project
# - Git repository should be initialized locally
#
# Usage: ./gh-setup.sh OWNER REPO [--public]
# Example: ./gh-setup.sh trackman golf-demo
# Example: ./gh-setup.sh trackman golf-demo --public

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_step() {
    echo -e "${BLUE}[STEP]${NC} $1"
}

# Check if arguments provided
if [ $# -lt 2 ] || [ $# -gt 3 ]; then
    print_error "Usage: $0 OWNER REPO [--public]"
    print_error "Example: $0 trackman golf-demo"
    print_error "Example: $0 trackman golf-demo --public"
    exit 1
fi

OWNER=$1
REPO=$2
VISIBILITY="--private"

if [ $# -eq 3 ] && [ "$3" = "--public" ]; then
    VISIBILITY="--public"
    print_warning "Repository will be created as PUBLIC"
else
    print_status "Repository will be created as PRIVATE"
fi

REPO_FULL="${OWNER}/${REPO}"

print_step "Setting up GitHub repository: ${REPO_FULL}"

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    print_error "GitHub CLI (gh) is not installed. Please install it first."
    print_error "Visit: https://cli.github.com/"
    exit 1
fi

# Check if authenticated
if ! gh auth status &> /dev/null; then
    print_error "Please authenticate with GitHub CLI first:"
    print_error "Run: gh auth login"
    exit 1
fi

# Check if we're in a git repository
if ! git rev-parse --git-dir &> /dev/null; then
    print_error "Not in a git repository. Please run 'git init' first."
    exit 1
fi

# Check if repository already exists
if gh repo view "$REPO_FULL" &> /dev/null; then
    print_error "Repository $REPO_FULL already exists"
    print_error "Choose a different name or delete the existing repository"
    exit 1
fi

# Create the repository
print_step "Creating GitHub repository..."
gh repo create "$REPO_FULL" \
    --source=. \
    $VISIBILITY \
    --description "GitHub Enterprise + Copilot demo repository showcasing development workflows and security features" \
    --add-readme=false || {
    print_error "Failed to create repository"
    exit 1
}

print_status "✅ Repository created: https://github.com/${REPO_FULL}"

# Set default branch to main
print_step "Setting default branch to main..."
gh repo edit "$REPO_FULL" --default-branch main || {
    print_warning "Could not set default branch (might already be main)"
}

# Push local code to repository
print_step "Pushing local code to repository..."
git branch -M main 2>/dev/null || true  # Rename branch to main if needed
git remote add origin "https://github.com/${REPO_FULL}.git" 2>/dev/null || {
    print_warning "Remote 'origin' already exists, updating URL..."
    git remote set-url origin "https://github.com/${REPO_FULL}.git"
}

git push -u origin main || {
    print_error "Failed to push to repository"
    print_error "Make sure you have committed your changes locally"
    exit 1
}

print_status "✅ Code pushed to repository"

# Add repository topics for discoverability
print_step "Adding repository topics..."
gh repo edit "$REPO_FULL" \
    --add-topic github-enterprise \
    --add-topic copilot \
    --add-topic demo \
    --add-topic typescript \
    --add-topic azure-boards \
    --add-topic security || {
    print_warning "Could not add topics"
}

# Create initial repository secrets (placeholders)
print_step "Setting up repository secrets (placeholders)..."

# Note: These are placeholder secrets for demo purposes
# In a real environment, you would use actual values
echo "Creating placeholder secrets for demo..."

# Example secrets that might be needed for CI/CD
gh secret set AZURE_CREDENTIALS --body "placeholder-for-azure-service-principal" --repo "$REPO_FULL" || {
    print_warning "Could not create AZURE_CREDENTIALS secret"
}

gh secret set DEMO_API_KEY --body "demo-api-key-placeholder" --repo "$REPO_FULL" || {
    print_warning "Could not create DEMO_API_KEY secret"
}

print_status "✅ Placeholder secrets created"

# Enable GitHub Pages (if public repository)
if [ "$VISIBILITY" = "--public" ]; then
    print_step "Enabling GitHub Pages..."
    gh api -X POST "repos/${REPO_FULL}/pages" \
        --field source='{
            "branch": "main",
            "path": "/"
        }' \
        -H "Accept: application/vnd.github+json" || {
        print_warning "Could not enable GitHub Pages (might not be available for this repository type)"
    }
fi

# Setup collaborators and teams (this requires organization membership)
print_step "Setting up collaborators and teams..."
print_warning "Note: Team assignments require organization admin permissions"

echo ""
print_status "=== MANUAL SETUP REQUIRED ==="
echo ""
echo "🔧 Complete these steps manually:"
echo ""
echo "1. Install Azure Boards app at organization level:"
echo "   → Go to: https://github.com/marketplace/azure-boards"
echo "   → Click 'Install' and configure for your organization"
echo ""
echo "2. Add development team to repository:"
echo "   → Go to: https://github.com/${REPO_FULL}/settings/access"
echo "   → Add team: @trackman/dev-champions with 'Write' permissions"
echo "   → Add team: @trackman/platform-team with 'Admin' permissions"
echo ""
echo "3. Update CODEOWNERS file:"
echo "   → Replace '@your-alias' with actual GitHub usernames"
echo "   → Replace team names with your organization's teams"
echo ""
echo "4. Configure Azure Boards connection:"
echo "   → In Azure DevOps, go to Project Settings → GitHub connections"
echo "   → Add connection to: https://github.com/${REPO_FULL}"
echo ""

print_status "=== NEXT STEPS ==="
echo ""
echo "✅ Repository created and configured: https://github.com/${REPO_FULL}"
echo ""
echo "🔒 Apply security and branch protection:"
echo "   cd $(pwd)"
echo "   ./demo/branch-protection.sh $OWNER $REPO"
echo ""
echo "🚀 Start the demo:"
echo "   1. Follow the script in demo/demo-script.md"
echo "   2. Create a feature branch and make changes"
echo "   3. Show Copilot generating code and tests"
echo "   4. Create PR with AB#123 reference"
echo ""

print_status "=== REPOSITORY INFORMATION ==="
echo "Repository URL: https://github.com/${REPO_FULL}"
echo "Clone URL: git clone https://github.com/${REPO_FULL}.git"
echo "Default branch: main"
echo "Visibility: $(echo $VISIBILITY | sed 's/--//')"
echo ""

print_status "🎉 GitHub repository setup complete!"
echo ""
echo "Run the branch protection script next:"
echo "    ./demo/branch-protection.sh $OWNER $REPO"
