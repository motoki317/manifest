# Work on an app

## Change an app

Edit the app's directory, then run these commands from the clone inside `nix develop`:

```sh
just setup        # once per clone: downloads the CRD schemas
just check tempo  # validates the app
just diff tempo   # diffs the rendered manifests against main
```

To compare against another revision, run `TARGET=<revision> just diff tempo`.

Edit an encrypted Secret with `.scripts/secret-edit.sh <file>`. Builds and diffs leave these Secrets out, both here and in CI.

Open a PR when the checks pass. CI validates every app and posts the diff as a comment.

## Check an app after the merge

`kubectl -n argocd get applications` must show the app as Synced and Healthy.

To read metrics, logs, or traces without a port-forward, call the service through the API server:

```sh
kubectl get --raw /api/v1/namespaces/<namespace>/services/<service>:<port>/proxy/<path>
```

## Add an app

Put `kustomization.yaml` in a new top-level directory. After the merge, Argo CD detects the directory, creates a namespace with the directory's name, and syncs the app from `main`.

If the app adds a route:

- Follow the [TLS rules](../../CLAUDE.md).
- Add its host to the `excludes` of `*.toki317.dev` in `ns-system/values.yaml`, so that no NeoShowcase app can claim it. CI fails if the host is missing there.

## Retire an app

1. Merge a PR that removes the app's directory. The Argo CD Application and its resources stay.
2. To delete the resources too, delete the Application in the Argo CD UI with cascading deletion.
