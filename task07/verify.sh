#!/usr/bin/env bash
source "$(dirname "$0")/../lib.sh"
NS=t07
H=php-apache
eq "scaleTargetRef" "php-apache" "$(jp -n $NS get hpa $H -o jsonpath='{.spec.scaleTargetRef.name}')"
eq "kind Deployment" "Deployment" "$(jp -n $NS get hpa $H -o jsonpath='{.spec.scaleTargetRef.kind}')"
eq "minReplicas 2" "2" "$(jp -n $NS get hpa $H -o jsonpath='{.spec.minReplicas}')"
eq "maxReplicas 6" "6" "$(jp -n $NS get hpa $H -o jsonpath='{.spec.maxReplicas}')"
eq "metryka cpu" "cpu" "$(jp -n $NS get hpa $H -o jsonpath='{.spec.metrics[0].resource.name}')"
eq "cel 50%" "50" "$(jp -n $NS get hpa $H -o jsonpath='{.spec.metrics[0].resource.target.averageUtilization}')"
result
