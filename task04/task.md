# Zadanie 04 - PV, PVC i Pod

**Namespace:** `t04`

W klastrze istnieje PV `pv-data`.

1. Utwórz PVC `data-pvc` w ns `t04` (2Gi, ReadWriteOnce, `storageClassName: manual`), które zwiąże się z `pv-data`.
2. Utwórz Pod `web` (obraz `nginx:1.26`) montujący to PVC w `/usr/share/nginx/html`.
3. Pod ma być w stanie Running.

Weryfikacja: `./run.sh verify 4`
