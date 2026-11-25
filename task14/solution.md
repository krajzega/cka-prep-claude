# Zadanie 14 - rozwiązanie

```bash
kubectl describe node node01 | grep -A6 Conditions   # Kubelet stopped posting node status
ssh node01
systemctl status kubelet
systemctl enable --now kubelet
journalctl -u kubelet --no-pager | tail
exit
echo kubelet > /opt/t14/cause.txt
kubectl get nodes
```
`enable --now` uruchamia usługę i włącza autostart.
