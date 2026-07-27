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

if [ -f "$XCOMPOSE" ]; then
    # Já existe um ~/.XCompose com outras customizações: preserva o conteúdo,
    # faz backup e só acrescenta o override da cedilha no final.
    BACKUP="$XCOMPOSE.bak.$(date +%Y%m%d%H%M%S)"
    cp "$XCOMPOSE" "$BACKUP"
    echo "[OK] Backup do ~/.XCompose existente salvo em $BACKUP"

    cat >> "$XCOMPOSE" << 'EOF'

<dead_acute> <c> : "ç"
<dead_acute> <C> : "Ç"
EOF
else
    # Cria o ~/.XCompose do zero
    cat > "$XCOMPOSE" << 'EOF'
include "%L"

<dead_acute> <c> : "ç"
<dead_acute> <C> : "Ç"
EOF
fi

echo "[OK] ~/.XCompose atualizado com sucesso."
echo ""
echo "Conteúdo:"
cat "$XCOMPOSE"
echo ""
echo "Pronto! Relogue a sessão (ou reinicie) para aplicar."
