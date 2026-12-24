#!/bin/bash

set -euxo pipefail

# https://docs.k3s.io/datastore/backup-restore

# Test for expected files
test -d /backup-target
test -f /backup-target/token
test -d /backup-target/db

# k3s writes to the database while this runs, so a plain copy can be corrupt.
apk add --no-cache sqlite
cp -a /backup-target /root/
rm /root/backup-target/db/state.db*
sqlite3 /backup-target/db/state.db ".backup /root/backup-target/db/state.db"
tar -zcvf /root/k3s-server.tar.gz -C /root backup-target

# Upload to GCS
gcloud auth activate-service-account backup@hobby-256508.iam.gserviceaccount.com --key-file=/keys/key.json
gsutil cp /root/k3s-server.tar.gz gs://toki317-backup/
