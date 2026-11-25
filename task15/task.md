# Zadanie 15 - Backup etcd

Wykonaj snapshot etcd i zapisz go jako `/opt/t15/etcd-backup.db` (na controlplane).

Parametry połączenia (endpoint, certyfikaty) ustal z manifestu statycznego poda etcd.
Snapshot ma zawierać aktualny stan klastra (w tym ConfigMap `before-backup` z ns `t15`).

Weryfikacja: `./run.sh verify 15`
