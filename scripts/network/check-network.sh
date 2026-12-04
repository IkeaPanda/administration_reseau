
#!/bin/bash

# Diagnostic réseau - EduTech Campus

echo "=== Diagnostic réseau EduTech Campus ==="

echo
echo "--- Interfaces réseau ---"
ip -br addr

echo
echo "--- Table de routage ---"
ip route

echo
echo "--- Transfert IP ---"
sysctl net.ipv4.ip_forward

echo
echo "--- État du pare-feu UFW ---"
if command -v ufw >/dev/null 2>&1; then
    sudo ufw status verbose
else
    echo "UFW n'est pas installé."
fi

echo
echo "=== Diagnostic terminé ==="
