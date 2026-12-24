# manifest

This repository stores the Kubernetes manifests for the services on `toki317.dev`, such as traQ, Harbor, and NeoShowcase. Each top-level directory is one app. Argo CD deploys each app from `main`, so **a merge to `main` changes the live service.**

You can render an app's manifests (without Secrets) with no cluster access. [Nix](https://nixos.org/download/) with flakes is the only requirement:

```sh
git clone https://github.com/motoki317/manifest && cd manifest
nix develop
just build tempo
```

- [Change, add, or retire an app](.github/guides/local.md)
- [Merge Renovate PRs that need manual review](.github/guides/renovate.md)
