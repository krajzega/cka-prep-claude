# Zadanie 09 - Taint, toleration i nodeSelector

**Namespace:** `t09`

Jeden z węzłów ma taint `dedicated=gpu:NoSchedule` i etykietę `disk=ssd`.

Utwórz Pod `gpu-pod` (obraz `nginx:1.26`) w ns `t09`, który uruchomi się **na węźle z etykietą `disk=ssd`** (użyj nodeSelector i odpowiedniej toleration).

Nie usuwaj tainta z węzła.

Weryfikacja: `./run.sh verify 9`
