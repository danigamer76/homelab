# 02 - Copias de seguridad y restauración

## Objetivo
Automatizar una copia de seguridad con registro y rotación, y **comprobar que se puede restaurar**. Una copia que no se ha probado no cuenta.

## Qué copio y dónde
- Origen: RELLENA (por ejemplo `/etc/pihole`)
- Destino: RELLENA (USB, carpeta en red, otro equipo)

## Script
[`backup.sh`](backup.sh): crea un `.tar.gz` con fecha, escribe un log y conserva solo las últimas copias. Léelo, entiéndelo y adáptalo antes de usarlo.

## Programación con cron
> RELLENA con tu línea real. Ejemplo, todos los días a las 03:00 (en el cron de root, porque `/etc/pihole` lo necesita):
```
sudo crontab -e
0 3 * * * ORIGEN=/etc/pihole DESTINO=/mnt/usb/backups /home/pi/backup.sh
```

## Prueba de restauración (obligatoria)
1. Extraer una copia en una carpeta temporal: `tar -xzf backup_FECHA.tar.gz -C /tmp/prueba`
2. Comparar con el original: `diff -r /etc/pihole /tmp/prueba/etc/pihole`
3. Anotar el resultado:

| Fecha | Copia usada | Resultado |
|---|---|---|
| RELLENA | RELLENA | RELLENA |

## Variante en Windows (procesos programados)
> Opcional: el mismo concepto con el Programador de tareas de Windows para copiar una carpeta. RELLENA si lo haces.

## Problemas y soluciones
> RELLENA.

## Qué aprendí
> RELLENA.
