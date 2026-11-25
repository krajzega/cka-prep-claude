# Zadanie 12 - RBAC: ServiceAccount, Role, RoleBinding

**Namespace:** `t12`

1. Utwórz ServiceAccount `deployer`.
2. Utwórz Role `deploy-manager`: na `deployments` (apiGroup `apps`) czasowniki `get,list,watch,create,update,patch`; na `pods` tylko `get,list`.
3. Powiąż Role z ServiceAccount przez RoleBinding `deployer-binding`.

Uprawnienia mają dotyczyć wyłącznie ns `t12`.

Weryfikacja: `./run.sh verify 12`
