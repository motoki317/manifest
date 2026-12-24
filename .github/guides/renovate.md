# Merge Renovate PRs

Most updates auto-merge. You must merge the remaining PRs yourself: major updates, releases without a timestamp, PRs whose `validate` check failed, and a few packages such as MongoDB and Open Wearables. The comments in [`auto-merge.json5`](../renovate/auto-merge.json5) and [`minimum-release-age.json5`](../renovate/minimum-release-age.json5) say why each one waits.

## 1. Find waiting PRs

List the open PRs from `app/moto-renovate`:

```sh
gh pr list --author app/moto-renovate --json number,title,autoMergeRequest,statusCheckRollup
```

Check PRs whose `autoMergeRequest` is empty or whose `validate` check failed. If `validate` failed, fix the cause before merging.

## 2. Check that the release is over 24 hours old

Use the first timestamp that exists:

1. `published_at` of the upstream GitHub release.
2. The date of the PR's last commit (Renovate commits only after the release): `gh pr view <n> --json commits --jq '.commits[-1].committedDate'`

The `neoshowcase` chart is an exception. The GitHub releases of traPtitech/NeoShowcase are versions of the app, not of the chart. Use the date of the commit `Update charts/neoshowcase to <version>` instead:

```sh
gh api 'repos/traPtitech/NeoShowcase/commits?path=charts/neoshowcase/Chart.yaml'
```

## 3. Check a database update

Renovate's major, minor, and patch labels do not match the upgrade rules of the databases.

- **MariaDB** requires no manual step. It runs `mariadb-upgrade` by itself on every version change.
- **MongoDB** starts a new minor or major version only if its `featureCompatibilityVersion` matches the currently running version. You can check the value with `kubectl -n db logs mongo-0 | grep 5853300`. This log line is available only soon after a restart because the kubelet rotates the log.

## 4. Merge

Pass the full SHA of the commit you reviewed to `--match-head-commit`:

```sh
gh pr merge <n> --squash --match-head-commit <sha>
```

Then [check the app](local.md#check-an-app-after-the-merge).
