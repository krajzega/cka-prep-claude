# Test CKA - 20 zadań (Killercoda CKA playground)

Struktura: `taskNN/{setup.sh, task.md, verify.sh, solution.md}` + `lib.sh` + `run.sh`.

## Użycie (na węźle controlplane, jako root)
```bash
tar xzf cka-test.tar.gz && cd cka-test
./run.sh setup 1      # przygotowanie środowiska zadania 1
./run.sh task 1       # treść zadania
./run.sh verify 1     # weryfikacja (PASS/FAIL, kod wyjścia 0 = zaliczone)
./run.sh solution 1   # rozwiązanie (dopiero po próbie!)
./run.sh verify-all   # podsumowanie wszystkich zadań
./run.sh cleanup      # sprzątanie namespace'ów, taintów, PriorityClass itd.
```
Zalecany tryb egzaminacyjny: uruchom `setup` dla wszystkich (`for i in $(seq 1 20); do ./run.sh setup $i; done`), rozwiązuj ~2 h, na końcu `verify-all`.

## Jak przenieść pliki do Killercoda
Killercoda nie ma uploadu. Najwygodniej wrzucić katalog do własnego repo (np. GitHub) i zrobić `git clone` w playground (github.com jest dostępny). Alternatywnie wklej pliki ręcznie.

## Założenia i ograniczenia
- Klaster 2-węzłowy (controlplane + node01), kubeadm, kubectl i dostęp ssh do node01 (zadania 9 i 14 wymagają workera).
- Zadanie 3 zmienia domyślną StorageClass w klastrze; zadanie 9 dodaje taint/etykietę na workerze; zadanie 14 zatrzymuje kubelet na workerze (setup czeka do 2 min na NotReady).
- Zadanie 19 instaluje `helm`, jeśli go brak (wymaga dostępu do raw.githubusercontent.com); chart jest lokalny.
- Zadania 7, 10, 11 weryfikują konfigurację obiektu (brak metrics-servera / kontrolera Ingress / pewności co do CNI).
- Zadanie 15: weryfikacja szuka klucza w pliku snapshotu; `etcdctl` może wymagać doinstalowania lub użycia przez pod etcd (patrz solution.md).
- Skrypty nie były uruchamiane na prawdziwym klastrze (sprawdzona składnia i działanie biblioteki na atrapie kubectl). Jeśli któraś weryfikacja zgłasza FAIL mimo poprawnego rozwiązania, sprawdź komunikat "otrzymano".
