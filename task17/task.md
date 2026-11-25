# Zadanie 17 - Kustomize: overlay

W `/root/work/t17/base` jest Deployment `web`. **Nie modyfikuj base.**

Utwórz overlay `/root/work/t17/overlays/prod/kustomization.yaml`, który:
- korzysta z `../../base`,
- ustawia namespace `t17-prod` i `namePrefix: prod-`,
- ustawia 3 repliki i obraz `nginx:1.26`,
- dodaje etykietę `env: prod` do zasobów (metadata).

Zastosuj overlay w klastrze (`kubectl apply -k`).

Weryfikacja: `./run.sh verify 17`
