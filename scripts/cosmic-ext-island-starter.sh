#!/bin/bash
# Script de inicializacao resiliente do Cosmic Notch / Dynamic Island

# Aguarda a sessao Wayland e socket do compositor ficarem prontos
for i in {1..60}; do
    if [ -n "$WAYLAND_DISPLAY" ] && [ -S "$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY" ]; then
        break
    fi
    sleep 0.5
done

# Aguarda o painel cosmic carregar
for i in {1..30}; do
    if pgrep -f "cosmic-panel" >/dev/null; then
        break
    fi
    sleep 0.5
done

sleep 1

# Garante que nao inicialize duplicado
if ! pgrep -f "/home/raphael/.local/bin/cosmic-ext-island" >/dev/null; then
    exec /home/raphael/.local/bin/cosmic-ext-island
fi
