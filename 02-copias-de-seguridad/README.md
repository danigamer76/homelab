# 02 - Copias de seguridad y restauración

## Objetivo
Automatizar una copia de seguridad con registro y rotación, y **comprobar que se puede restaurar**.

## Qué copio y dónde
- Origen: `/etc/pihole` (configuración, listas y bases de datos de Pi-hole), en la Pi.
- Destino: `/home/pi2whole/backups`, en la propia Pi. El script conserva las últimas 7 copias.
- Copia en mi PC: descarga manual con `scp` a una carpeta fuera del repositorio.

## Script
[`backup.sh`](backup.sh) crea un `.tar.gz` con fecha, escribe un log y conserva solo las últimas copias.

## Procedimiento manual
1. Copia de `backup.sh` a la Pi con `scp`.
2. En la Pi: `sudo ORIGEN=/etc/pihole DESTINO=/home/pi2whole/backups LOG=/home/pi2whole/backup.log ./backup.sh`
3. Descarga a mi PC con `scp` a una carpeta fuera del repositorio.
4. Comprobación del contenido con `tar -tzf`.

## Programación con cron
Programada el 25/12/2026 en el cron de root (`sudo crontab -e`), una vez por semana, los domingos a las 03:00:
```
0 3 * * 0 ORIGEN=/etc/pihole DESTINO=/home/pi2whole/backups LOG=/home/pi2whole/backup.log /home/pi2whole/backup.sh
```
**Verificada:** la primera ejecución automática fue el 27/12/2026 a las 03:00:01 y terminó a las 03:01:11 con `OK` (`backup_2026-12-27_030001.tar.gz`, 90 MB).

## Prueba de restauración (obligatoria)
Extraje la copia en `/tmp/prueba` y la comparé con el original con `diff -rq`.

| Fecha      | Copia usada | Resultado |
|------------|-------------|-----------|
| 25/12/2026 | backup_2026-12-25_030016.tar.gz (90 MB, creada en algo más de un minuto) | Idéntica, salvo `pihole-FTL.db-shm` y `pihole-FTL.db-wal`, archivos temporales de la base de datos en uso. |

## Problemas y soluciones
- Escribí `backup_FECHA` en el comando en vez del nombre real del archivo, y `tar` no lo encontró. Ahora completo el nombre con la tecla Tab.

## Qué aprendí
- Una copia de seguridad no vale hasta que se restaura. Extraje la copia en una carpeta temporal y la comparé con el original con `diff -rq`: solo diferían dos archivos temporales de la base de datos en uso, y los de configuración coincidían.
- Una base de datos en funcionamiento puede dar diferencias al copiarla sin que haya un error. Para una restauración seria de Pi-hole existe Teleporter, que dejo como mejora.
- Las copias contienen datos sensibles (configuración e historial de consultas), así que las guardo fuera del repositorio y las excluyo con `.gitignore`.
- Programé la copia en el cron de root, una vez por semana en lugar de a diario, para escribir menos en la microSD.
- Un error mío fue escribir el marcador `FECHA` en vez del nombre real del archivo. Ahora completo los nombres con la tecla Tab.