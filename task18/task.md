# Zadanie 18 - ConfigMap i Secret w Podzie

**Namespace:** `t18`

1. Utwórz ConfigMap `app-settings` z kluczem `LOG_LEVEL=debug`.
2. Utwórz Secret `db-secret` z kluczem `DB_PASSWORD=S3cret!`.
3. Utwórz Pod `consumer` (`busybox:1.36`, polecenie `sleep 3600`):
   - zmienna `LOG_LEVEL` z ConfigMap `app-settings`,
   - zmienna `DB_PASSWORD` z Secretu `db-secret`,
   - Secret zamontowany **tylko do odczytu** jako wolumen w `/etc/db`.

Weryfikacja: `./run.sh verify 18`
