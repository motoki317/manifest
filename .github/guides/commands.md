# Local command reference

## `just build <dir>`

Render the app with Kustomize and Helm. The Nix shell uses a dry-run ksops plugin, not the cluster decryption key.

## `NAMESPACE`

Set the default namespace for local build output. By default the build uses the directory name. An explicit namespace in a manifest wins.

## `just setup`

Download the custom resource schemas into `.crd/`. The setup script needs network access and `wget` on `PATH`.

## `just check <dir>`

Build the app and validate it with kubeconform. Run `just setup` first.

## `just diff <dir>`

Compare the current build with a Git revision. The comparison ignores fields that charts generate on each render.

## `TARGET`

Git revision for `just diff`. Defaults to `main`.

## `DYFF_OPTIONS`

Options passed to dyff. Defaults to `--omit-header`.
