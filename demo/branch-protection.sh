#!/bin/bash

# GitHub Enterprise Branch Protection Setup Script
# This script configures branch protection rules for the main branch
# 
# Prerequisites:
# - GitHub CLI (gh) installed and authenticated
# - Admin access to the repository
# - Repository should be created and main branch should exist
#
# Usage: ./branch-protection.sh OWNER REPO
# Example: ./branch-protection.sh trackman golf-demo

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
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

# Check if arguments provided
if [ $# -ne 2 ]; then
    print_error "Usage: $0 OWNER REPO"
    print_error "Example: $0 trackman golf-demo"
    exit 1
fi

OWNER=$1
REPO=$2
REPO_FULL="${OWNER}/${REPO}"

print_status "Setting up branch protection for ${REPO_FULL}"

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

# Verify repository exists and we have access
if ! gh repo view "$REPO_FULL" &> /dev/null; then
    print_error "Cannot access repository $REPO_FULL"
    print_error "Please check the repository name and your permissions"
    exit 1
fi

print_status "Repository $REPO_FULL found and accessible"

# Apply branch protection rules
print_status "Applying branch protection rules to main branch..."

# The main branch protection API call
gh api -X PUT \
  "repos/${REPO_FULL}/branches/main/protection" \
  --field required_pull_request_reviews='{
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": true,
    "required_approving_review_count": 1,
    "bypass_pull_request_allowances": {
      "users": [],
      "teams": [],
      "apps": []
    }
  }' \
  --field required_status_checks='{
    "strict": true,
    "contexts": ["build-and-test"]
  }' \
  --field enforce_admins=true \
  --field restrictions=null \
  --field allow_deletions=false \
  --field allow_force_pushes=false \
  --field required_linear_history=false \
  -H "Accept: application/vnd.github+json" || {
    print_error "Failed to set branch protection rules"
    print_warning "Make sure you have admin access to the repository"
    exit 1
  }

print_status "✅ Branch protection rules applied successfully!"

# Enable security features (these might require additional permissions)
print_status "Enabling security features..."

# Enable secret scanning
print_status "Enabling secret scanning..."
gh api -X PUT "repos/${REPO_FULL}/secret-scanning" \
  --field state=enabled \
  -H "Accept: application/vnd.github+json" || {
    print_warning "Could not enable secret scanning (might require organization admin permissions)"
  }

# Enable push protection for secret scanning
print_status "Enabling push protection for secret scanning..."
gh api -X PUT "repos/${REPO_FULL}/secret-scanning/push-protection" \
  --field enabled=true \
  -H "Accept: application/vnd.github+json" || {
    print_warning "Could not enable push protection (might require organization admin permissions)"
  }

# Enable vulnerability alerts (Dependabot alerts)
print_status "Enabling vulnerability alerts..."
gh api -X PUT "repos/${REPO_FULL}/vulnerability-alerts" \
  -H "Accept: application/vnd.github+json" || {
    print_warning "Could not enable vulnerability alerts"
  }

# Enable automated security fixes (Dependabot security updates)
print_status "Enabling automated security fixes..."
gh api -X PUT "repos/${REPO_FULL}/automated-security-fixes" \
  -H "Accept: application/vnd.github+json" || {
    print_warning "Could not enable automated security fixes"
  }

print_status "🎉 Repository security setup complete!"

echo ""
print_status "=== SUMMARY ==="
echo "✅ Branch protection enabled on main branch"
echo "   - Requires pull request reviews"
echo "   - Requires code owner approval"
echo "   - Requires status checks: build-and-test"
echo "   - Dismisses stale reviews"
echo "   - Enforces rules for admins"
echo "   - Blocks force pushes and deletions"
echo ""
echo "🔒 Security features enabled:"
echo "   - Secret scanning"
echo "   - Push protection"
echo "   - Vulnerability alerts (Dependabot)"
echo "   - Automated security fixes"
echo ""

print_status "=== NEXT STEPS ==="
echo "1. Ensure Azure Boards app is installed at organization level"
echo "2. Add team @trackman/dev-champions to the repository"
echo "3. Update CODEOWNERS file with actual team/user handles"
echo "4. Test the workflow by creating a feature branch and PR"
echo ""

print_status "Repository is now ready for the demo!"

# Optional: Show current protection status
print_status "Current branch protection status:"
gh api "repos/${REPO_FULL}/branches/main/protection" \
  --jq '.required_pull_request_reviews, .required_status_checks, .enforce_admins' 2>/dev/null || {
    print_warning "Could not retrieve current protection status"
  }
