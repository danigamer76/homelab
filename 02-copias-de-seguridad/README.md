# 02 - Copias de seguridad y restauración

## Objetivo
Automatizar una copia de seguridad con registro y rotación, y **comprobar que se puede restaurar**. Una copia que no se ha probado no cuenta.

## Qué copio y dónde
- Origen: RELLENA (por ejemplo `/etc/pihole`)
- Destino: RELLENA (USB, carpeta en red, otro equipo)

## Script
[`backup.sh`](backup.sh): crea un `.tar.gz` con fecha, escribe un log y conserva solo las últimas copias. Léelo, entiéndelo y adáptalo antes de usarlo.

## Procedimiento manual
1. Copia de `backup.sh` a la Pi con `scp`.
2. En la Pi: `sudo ORIGEN=/etc/pihole DESTINO=/home/pi2whole/backups LOG=/home/pi2whole/backup.log ./backup.sh`
3. Descarga a mi PC con `scp` a una carpeta fuera del repositorio.
4. Comprobación del contenido con `tar -tzf`.

## Prueba de restauración (obligatoria)
Extraje la copia en `/tmp/prueba` y la comparé con el original con `diff -rq`.

| Fecha      | Copia usada | Resultado |
|------------|-------------|-----------|
| 25/12/2026 | backup_2026-12-25_030016.tar.gz (90 MB, creada en algo más de un minuto) | Idéntica, salvo `pihole-FTL.db-shm` y `pihole-FTL.db-wal`, archivos temporales de la base de datos en uso. |

## Variante en Windows (procesos programados)
> Opcional: el mismo concepto con el Programador de tareas de Windows para copiar una carpeta. RELLENA si lo haces.

## Problemas y soluciones
- Escribí `backup_FECHA` en el comando en vez del nombre real del archivo, y `tar` no lo encontró. Ahora completo el nombre con la tecla Tab.

## Qué aprendí
> RELLENA.
