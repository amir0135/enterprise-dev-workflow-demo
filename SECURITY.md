# Security Policy

## Reporting Security Vulnerabilities

If you discover a security vulnerability, please report it to our security team immediately:
- Email: security@company.com
- Do not create public GitHub issues for security vulnerabilities

## Security Best Practices

### Secret Management
- **Never commit secrets, API keys, or credentials to the repository**
- Use environment variables or secure secret management services
- Rotate keys and tokens regularly
- Review code for accidentally committed secrets before pushing

### Repository Security Features

We recommend enabling these GitHub security features:

#### Secret Scanning & Push Protection (Organization/Repository Level)
```bash
# Enable via GitHub CLI (requires admin permissions)
gh api -X PUT repos/OWNER/REPO/secret-scanning --field "state=enabled"
gh api -X PUT repos/OWNER/REPO/secret-scanning/enablement --field "push_protection=enabled"
```

Or enable through GitHub UI:
1. Go to repository Settings → Security & analysis
2. Enable "Secret scanning" and "Push protection"

#### Dependabot Security Updates
- Automatically enabled via `.github/dependabot.yml`
- Reviews and updates vulnerable dependencies weekly
- Auto-merges minor security updates when CI passes

#### CodeQL Analysis
- Configured in `.github/workflows/codeql.yml`
- Scans code for security vulnerabilities and coding errors
- Runs on every push to main and weekly schedule

## Incident Response

1. **Immediate**: Revoke any exposed credentials
2. **Assess**: Determine scope and impact of the security issue
3. **Contain**: Apply fixes and security patches
4. **Document**: Record incident details and lessons learned
5. **Communicate**: Notify relevant stakeholders

## Security Updates

This policy is reviewed quarterly and updated as needed.
