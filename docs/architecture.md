# Architecture

The repository keeps source, verification, and operational boundaries separate.

```mermaid
flowchart LR
    A[Protected local secrets] --> B[Dedicated GitHub account]
    B --> C[SSH and GPG public keys]
    C --> D[Repository authentication]
    D --> E[Signed commit verification]
    E --> F[Protected main branch rules]
    F --> G[Verified repository state]
```

Private keys and passphrases remain outside the repository. Only public keys and verified non-secret metadata are uploaded to GitHub.
