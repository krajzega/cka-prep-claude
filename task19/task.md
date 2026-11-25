# Zadanie 19 - Helm: install i upgrade

**Namespace:** `t19`; chart lokalny: `/root/work/t19/mychart`

1. Zainstaluj chart jako release `web` w ns `t19` z wartościami: `replicaCount=2`, `service.type=NodePort`.
2. Następnie wykonaj `helm upgrade` release `web` ustawiając `replicaCount=3`. **Typ Service musi pozostać NodePort.**
3. Release ma mieć status `deployed`, a 3 repliki mają być gotowe.

Weryfikacja: `./run.sh verify 19`
