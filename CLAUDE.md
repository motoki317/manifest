# Changes

- A merge to `main` changes live services. Before a PR, run `just check <app>` and `just diff <app>`, as [local.md](.github/guides/local.md) describes.

# TLS for routes

- Give a new IngressRoute `entryPoints: [websecure]` and no `tls` section. The `websecure` entrypoint turns TLS on and serves the shared `toki317.dev` + `*.toki317.dev` certificate, both set up in `traefik/`.
- Never add a per-host cert-manager Certificate. A per-host certificate publishes its hostname in public CT logs, while the shared one publishes only `*.toki317.dev`.
- Name each host one label under `toki317.dev`. The wildcard does not cover `foo.bar.toki317.dev`.
