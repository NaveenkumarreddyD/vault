#!/usr/bin/env bash
set -euo pipefail
missing=0
if grep -Rni "CHANGE_ME" .; then
  echo "Placeholders remain. Replace them before production deployment."
  missing=1
fi
for f in envs/*/values.yaml envs/*/vault-values.yaml bootstrap/*.yaml charts/vault-app/*.yaml charts/vault-app/templates/*.yaml; do
  python3 - <<PY
import yaml, sys
p='$f'
with open(p) as fh:
    list(yaml.safe_load_all(fh))
print('YAML OK:', p)
PY
done
exit $missing
