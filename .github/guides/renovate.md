# Renovate PRs

Renovate opens its PRs as `app/moto-renovate`. The comments in [`minimum-release-age.json5`](../renovate/minimum-release-age.json5) and [`auto-merge.json5`](../renovate/auto-merge.json5) say which updates wait a day, which auto-merge, and which wait for a person.

## Find the PRs that wait for a person

Review major updates, PRs without `autoMergeRequest`, and auto-merge PRs whose `validate` check failed.

Check each PR's `autoMergeRequest` field (`gh pr view <n> --json autoMergeRequest`) instead of guessing from the registry. Docker Hub images with over 1000 tags, such as traefik, mongo, and victoriametrics/*, often get no release timestamp because Docker Hub answers 403 past page 10 of the tag list. Even so, grafana/tempo with 14k tags still got one.

## Check the release age

Merge a release without a timestamp once it is over 24 hours old. Read its age from the upstream GitHub release's `published_at` or from the PR's last commit (`gh pr view <n> --json commits --jq '.commits[-1].committedDate'`). Renovate commits only after the release exists, so the last commit reflects the release time.

The `neoshowcase` chart (`oci://ghcr.io/traptitech/charts`) has no GitHub release. The `v1.10.x` releases of traPtitech/NeoShowcase are app versions whose numbers overlap the chart's versions. Instead, read the chart's release time from the `Update charts/neoshowcase to <version>` commit listed by `gh api 'repos/traPtitech/NeoShowcase/commits?path=charts/neoshowcase/Chart.yaml'`.

## Database updates

Renovate's update types do not follow database upgrade rules.

- MariaDB runs `mariadb-upgrade` on every version change (`MARIADB_AUTO_UPGRADE` in [`db/mariadb-stateful-set.yaml`](../../db/mariadb-stateful-set.yaml)).
- A MongoDB minor or major update requires the matching featureCompatibilityVersion. Right after the restart, before the kubelet rotates the log, `kubectl -n db logs mongo-0 | grep 5853300` shows the current value.

## Merge

Merge with `gh pr merge <n> --squash --match-head-commit <sha>`, using the full head SHA that you reviewed. Then check that the app's Argo CD Application reaches Synced and Healthy with `kubectl -n argocd get applications`.

Traefik writes no access log. To read VictoriaMetrics, VictoriaLogs, or Tempo without a port-forward, go through the API server's service proxy: `kubectl get --raw /api/v1/namespaces/<namespace>/services/<service>:<port>/proxy/<path>`.
