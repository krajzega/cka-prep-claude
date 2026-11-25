# Zadanie 03 - StorageClass - zmiana domyślnej

1. Utwórz StorageClass `local-storage`: provisioner `rancher.io/local-path`, `volumeBindingMode: WaitForFirstConsumer`, `reclaimPolicy: Retain`. Na początku **nie** ustawiaj jej jako domyślnej.
2. Zpatchuj `local-storage`, aby stała się domyślna.
3. Upewnij się, że `local-storage` jest jedyną domyślną klasą.

Nie usuwaj żadnej istniejącej StorageClass.

Weryfikacja: `./run.sh verify 3`
