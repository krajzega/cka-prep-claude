# Zadanie 10 - NetworkPolicy (ingress)

**Namespace:** `t10`

Utwórz NetworkPolicy `backend-allow` w ns `t10`:
- dotyczy podów z etykietą `app=backend`,
- zezwala na ruch **przychodzący tylko** z podów z etykietą `role=frontend` (ten sam namespace) na port TCP 80,
- typ polityki: Ingress.

(Weryfikowana jest konfiguracja obiektu; egzekwowanie zależy od CNI.)

Weryfikacja: `./run.sh verify 10`
