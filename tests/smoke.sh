#!/bin/sh
set -eu
image=${1:?usage: smoke.sh IMAGE}
test "$(docker image inspect "$image" --format '{{.Config.User}}')" = "1000:1000"
docker run --rm -i --network none --read-only --cap-drop ALL --security-opt no-new-privileges --tmpfs /tmp:rw,exec,nodev,nosuid,mode=1777,size=512m --entrypoint /bin/sh "$image" -s <<'SCRIPT'
set -eu
test "$(id -u):$(id -g)" = 1000:1000
if touch /work/denied; then echo "unexpected root filesystem write" >&2; exit 1; fi
: > /tmp/ok
python3 -c 'import sys,sqlite3,ssl,json; assert sys.version_info[:3] == (3,15,3); assert ssl.create_default_context().cert_store_stats()["x509_ca"] > 0; c=sqlite3.connect(":memory:"); assert c.execute("select 6*7").fetchone()==(42,); assert json.loads("{\"ok\":true}")["ok"]'
python3 -m venv /tmp/venv
/tmp/venv/bin/python -c 'import sys; assert sys.prefix != sys.base_prefix'
echo 'PASS: application function, rootless identity, read-only root, writable tmp'
SCRIPT
