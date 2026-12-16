#!/usr/bin/env bash
# Полный прогон перевода диалогов: извлечение -> перевод -> починка -> сборка мода.
#   ./run_all.sh            # перевод + сборка файлов в build/ProjectALifeNPCs-RU
#   ./run_all.sh check      # только проверка уже собранного
set -euo pipefail
cd "$(dirname "$0")"

if [[ "${1:-}" == "check" ]]; then
  python3 check.py
  python3 coverage.py | tail -3
  exit 0
fi

python3 extract.py | tail -2
CONC="${CONC:-8}" python3 translate.py
python3 repair.py
python3 apply.py | tail -20
python3 check.py | tail -5
python3 coverage.py | tail -3
