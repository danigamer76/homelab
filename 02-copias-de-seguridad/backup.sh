#!/bin/bash
# Copia de seguridad sencilla: archivo con fecha, log y rotacion.
# Uso: ORIGEN=/carpeta DESTINO=/destino ./backup.sh
set -u

ORIGEN="${ORIGEN:-/etc/pihole}"
DESTINO="${DESTINO:-/mnt/usb/backups}"
LOG="${LOG:-/var/log/backup-homelab.log}"
MANTENER="${MANTENER:-7}"   # cuantas copias conservar

FECHA=$(date +%Y-%m-%d_%H%M%S)
ARCHIVO="$DESTINO/backup_$FECHA.tar.gz"

echo "$(date '+%F %T') INICIO copia de $ORIGEN" >> "$LOG"
mkdir -p "$DESTINO"

if tar -czf "$ARCHIVO" "$ORIGEN" 2>>"$LOG"; then
  echo "$(date '+%F %T') OK $ARCHIVO" >> "$LOG"
else
  echo "$(date '+%F %T') ERROR al crear $ARCHIVO" >> "$LOG"
  exit 1
fi

# Rotacion: borra las copias mas antiguas
ls -1t "$DESTINO"/backup_*.tar.gz | tail -n +$((MANTENER + 1)) | xargs -r rm --
