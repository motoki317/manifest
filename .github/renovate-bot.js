module.exports = {
  "$schema": "https://docs.renovatebot.com/renovate-schema.json",
  "username": "moto-renovate[bot]",
  "gitAuthor": "moto-renovate <138499486+moto-renovate[bot]@users.noreply.github.com>",
  "platform": "github",
  "repositories": [
    "motoki317/manifest",
    "motoki317/agtlog",
    "motoki317/animovi",
    "motoki317/kd",
    "motoki317/ksync",
    "motoki317/noctiluca",
    "motoki317/sc",
    "motoki317/vrc-tsuyaku",
    "motoki317/portfolio",
  ],
  "onboardingConfig": {
    "extends": [
      "config:recommended",
      "github>motoki317/manifest//.github/renovate/auto-merge.json5",
      "github>motoki317/manifest//.github/renovate/minimum-release-age.json5",
      "github>motoki317/manifest//.github/renovate/semantic-commits.json5",
      "github>motoki317/manifest//.github/renovate/commit-message.json5",
    ],
  },
  "hostRules": [
    {
      "hostType": "docker",
      "matchHost": "docker.io",
      "username": "motoki317",
      "password": process.env.RENOVATE_DOCKER_IO_TOKEN,
    },
    {
      "hostType": "docker",
      "matchHost": "ghcr.io",
      "username": "motoki317",
      "password": process.env.RENOVATE_GHCR_IO_TOKEN,
    }
  ],
}
