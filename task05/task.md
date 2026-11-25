# Zadanie 05 - Sidecar ze wspólnym wolumenem

**Namespace:** `t05`

Deployment `legacy-app` zapisuje logi do pliku `/var/log/app.log`.

Dodaj do niego kontener sidecar:
- nazwa `log-shipper`, obraz `busybox:1.36`, polecenie `tail -F /var/log/app.log`,
- oba kontenery współdzielą wolumen `emptyDir` o nazwie `logs` zamontowany w `/var/log`.

`kubectl logs deploy/legacy-app -c log-shipper` ma pokazywać wpisy aplikacji.

Weryfikacja: `./run.sh verify 5`
