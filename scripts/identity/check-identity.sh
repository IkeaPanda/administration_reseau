
#!/bin/bash

# Diagnostic identité - EduTech Campus

echo "=== Diagnostic identité EduTech Campus ==="

echo
echo "--- État des services ---"

for service in slapd sssd smbd; do
    if systemctl is-active --quiet "$service"; then
        echo "[ACTIF] $service"
    else
        echo "[INACTIF] $service"
    fi
done

echo
echo "--- Vérification de la configuration SSSD ---"
if command -v sssctl >/dev/null 2>&1; then
    sudo sssctl config-check
else
    echo "SSSD n'est pas installé."
fi

echo
echo "--- Résolution de l'utilisateur admin.test ---"
if getent passwd admin.test; then
    echo "Utilisateur trouvé."
else
    echo "Utilisateur introuvable."
fi

echo
echo "--- Groupes LDAP ---"
for group in g_personnel g_enseignants g_etudiants; do
    if getent group "$group"; then
        echo "Groupe trouvé : $group"
    else
        echo "Groupe introuvable : $group"
    fi
done

echo
echo "=== Diagnostic terminé ==="
