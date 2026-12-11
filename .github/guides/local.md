# Render an app

```sh
nix develop
just build tempo
```

Run these commands from the clone with Nix flakes enabled. The build prints YAML. It does not connect to the cluster.

To check a change, run `just setup` once to download the schemas, then `just check tempo`. Run `just diff tempo` to compare the result with `main`. See the [command reference](commands.md) to choose another base.

## Add a service

Put its `kustomization.yaml` in a top-level directory named for the app and namespace. Follow the [TLS rules](../../CLAUDE.md) for routes. Open a PR and read the Diff and Validate checks before merging. A merge deploys the change.

## Retire a service

Removing the directory stops discovery but does not remove the Application. After the removal merges, use cascading deletion in the Argo CD UI **only if you want to delete its resources**.
