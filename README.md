# Jori Alen

Jori Alen leads propulsion and rapid-prototyping work for the virtual-coworker program.

## Purpose

This repository uses GitHub's SHA-256 object format and a dedicated account for a focused workspace:

- propulsion-system design;
- rapid-prototyping planning;
- reproducible local verification;
- secure GitHub authentication and signed commits.

## Verification

Run:

```powershell
pwsh -NoProfile -File tests/Verify-Repository.ps1
```

The test checks required files, safe repository structure, and the absence of secret values.

## Security

Never commit passwords, passphrases, private keys, recovery codes, or real email addresses. Keep credentials in the protected local secret file and use a verified GitHub noreply address for commits.
