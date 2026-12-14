#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "activemq-artemis: Maven 3.6.3 tolerates legacy parent.relativePath, JDK 8, targeted artemis-selector"
curl -fsSL https://archive.apache.org/dist/maven/maven-3/3.6.3/binaries/apache-maven-3.6.3-bin.tar.gz -o /tmp/maven363.tgz
tar xzf /tmp/maven363.tgz -C /tmp
/tmp/apache-maven-3.6.3/bin/mvn -B -ntp -pl artemis-selector -am test -DfailIfNoTests=false
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
