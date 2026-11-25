#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t18
eq "Pod Running" "Running" "$(jp -n $NS get pod consumer -o jsonpath='{.status.phase}')"
eq "LOG_LEVEL w kontenerze" "debug" "$(kubectl -n $NS exec consumer -- printenv LOG_LEVEL 2>/dev/null)"
eq "DB_PASSWORD w kontenerze" "S3cret!" "$(kubectl -n $NS exec consumer -- printenv DB_PASSWORD 2>/dev/null)"
eq "plik /etc/db/DB_PASSWORD" "S3cret!" "$(kubectl -n $NS exec consumer -- cat /etc/db/DB_PASSWORD 2>/dev/null)"
eq "mount readOnly" "true" "$(jp -n $NS get pod consumer -o jsonpath='{.spec.containers[0].volumeMounts[?(@.mountPath=="/etc/db")].readOnly}')"
eq "LOG_LEVEL z ConfigMap (ref)" "app-settings" "$(jp -n $NS get pod consumer -o jsonpath='{.spec.containers[0].env[?(@.name=="LOG_LEVEL")].valueFrom.configMapKeyRef.name}')"
eq "DB_PASSWORD z Secret (ref)" "db-secret" "$(jp -n $NS get pod consumer -o jsonpath='{.spec.containers[0].env[?(@.name=="DB_PASSWORD")].valueFrom.secretKeyRef.name}')"
result
