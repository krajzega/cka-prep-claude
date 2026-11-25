# Zadanie 20 - Static Pod

Na węźle **controlplane** utwórz Static Pod:
- nazwa `static-web`, namespace `t20`,
- obraz `nginx:1.26`, kontener `web`, port 80,
- manifest ma trafić do katalogu manifestów statycznych kubeleta.

Pod ma być widoczny jako Running w `kubectl -n t20 get pods`.

Weryfikacja: `./run.sh verify 20`
