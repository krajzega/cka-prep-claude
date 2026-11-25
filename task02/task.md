# Zadanie 02 - Deployment + Service NodePort

**Namespace:** `relative`

W namespace `relative` istnieje Deployment `nodeport-deployment`.

1. Skonfiguruj Deployment tak, by kontener deklarował port 80: `name=http`, protokół TCP.
2. Utwórz Service `nodeport-service` wystawiający port kontenera 80 (TCP), `nodePort` 30080.
3. Service ma być typu NodePort i kierować ruch do podów tego Deploymentu.

Weryfikacja: `./run.sh verify 2`
