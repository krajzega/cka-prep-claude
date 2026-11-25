# Zadanie 01 - Rollback i aktualizacja Deploymentu

**Namespace:** `t01`

Deployment `web` został wadliwie zaktualizowany i nowe pody nie startują.

1. Przywróć ostatnią działającą rewizję.
2. Następnie zaktualizuj obraz kontenera `nginx` do `nginx:1.26`.
3. Wszystkie 3 repliki mają być dostępne.

Weryfikacja: `./run.sh verify 1`
