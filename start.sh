#!/bin/bash
# backend/start.sh

# Ejecutar migraciones (opcional)
php artisan migrate --force

# Lanzar simulación en segundo plano
php artisan simular:precios --loop --interval=5 &

# Iniciar Apache
apache2-foreground
