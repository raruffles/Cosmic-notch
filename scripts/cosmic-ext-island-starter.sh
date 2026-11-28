#!/bin/bash
# Script de inicializacao resiliente do Cosmic Notch / Dynamic Island

# Detecta automaticamente o socket Wayland ativo na sessao
for i in {1..60}; do
    WL_SOCK=$(ls -t "$XDG_RUNTIME_DIR"/wayland-* 2>/dev/null | grep -E 'wayland-[0-9]+$' | head -n 1)
    if [ -n "$WL_SOCK" ] && [ -S "$WL_SOCK" ]; then
        export WAYLAND_DISPLAY="$(basename "$WL_SOCK")"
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
if ! pgrep -f "/home/raphael/.local/bin/cosmic-ext-island$" >/dev/null; then
    exec /home/raphael/.local/bin/cosmic-ext-island
fi
