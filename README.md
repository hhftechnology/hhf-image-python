# HHF independent Rootless Python runtime

Independent rootless packaging policy around the identified official upstream image. Not endorsed by its original supplier. No upstream logo, mutable base tag without digest, added package manager dependency, full upstream variant parity, or public release claim. Use explicit mounts for writable storage.

```sh
docker build -t hhf-factory-batch3/python:local-20261231 .
bash tests/smoke.sh hhf-factory-batch3/python:local-20261231
```

Native AMD64 results are recorded separately. ARM64 is not claimed before native tests. Promotion also requires exact-digest security notices, SBOM, source obligations, namespace clearance and owner approval.

## Preview status

Source-only recipe. **No container image release is authorized.** The two native acceptance jobs are secretless and create local test images only. Passing those tests is not a release: exact-digest security scanning, complete corresponding-source/license and notice review, signing, and destination collision checks are separate gates. See the central [HHF Image Factory](https://github.com/hhftechnology/hhf-image-factory).
