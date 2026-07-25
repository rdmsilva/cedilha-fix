#!/bin/bash
# fix-cedilha.sh
# Configura o cedilha (ç) no teclado US International no Manjaro/Arch.
# Faz apóstrofo morto + c = ç em vez de ć (default do locale en_US).
# Funciona em GTK, Qt e XWayland (KDE/GNOME, X11/Wayland).

set -e

XCOMPOSE="$HOME/.XCompose"

# Verifica se o arquivo já existe e já tem o override
if [ -f "$XCOMPOSE" ] && grep -q 'dead_acute.*<c>.*ç' "$XCOMPOSE"; then
    echo "[OK] ~/.XCompose já está configurado. Nada a fazer."
    exit 0
fi

# Cria/atualiza o ~/.XCompose
cat > "$XCOMPOSE" << 'EOF'
include "%L"

<dead_acute> <c> : "ç"
<dead_acute> <C> : "Ç"
EOF

echo "[OK] ~/.XCompose criado com sucesso."
echo ""
echo "Conteúdo:"
cat "$XCOMPOSE"
echo ""
echo "Pronto! Relogue a sessão (ou reinicie) para aplicar."
