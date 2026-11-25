# Zadanie 06 - Requests/limits i ResourceQuota

**Namespace:** `t06`

Deployment `api` (3 repliki) nie ma żadnych podów. Ustal przyczynę i napraw problem **bez zmiany** ResourceQuota `compute`.

Kontener ma mieć: requests `cpu=100m`, `memory=128Mi`; limits `cpu=200m`, `memory=256Mi`. Wszystkie 3 repliki mają być gotowe.

Weryfikacja: `./run.sh verify 6`
