# Homelab con Raspberry Pi Zero 2 W

Proyecto personal para practicar administración de sistemas, redes y monitorización en casa. Cada carpeta documenta una práctica: qué hice, cómo, qué falló y qué aprendí.

## Cómo encaja todo

```
                  Router (192.168.1.1)
                   /                 \
 Raspberry Pi Zero 2 W            PC con Windows 11 Pro
 192.168.1.111                    192.168.1.113
 - Pi-hole (DNS)                  - Uptime Kuma (Docker) -> avisos por Telegram
 - rsyslog --- logs (TCP 514) --> - Visual Syslog Server
 - log2ram (/var/log en RAM)
 - cron + backup.sh (copias semanales)

 Uptime Kuma vigila la Pi: ping, puerto 53, consulta DNS y web de Pi-hole.
```

## Entorno

- Raspberry Pi Zero 2 W (512 MB de RAM)
- Sistema: Raspberry Pi OS (basado en Debian 12 bookworm), arm64
- PC de sobremesa con Windows 11 Pro (Uptime Kuma en Docker y receptor de logs)

## Proyectos

- [x] [01 - Pi-hole](01-pihole/README.md): DNS local con filtrado de publicidad, pruebas con `nslookup` y actualización.
- [x] [02 - Copias de seguridad y restauración](02-copias-de-seguridad/README.md): script con cron, rotación y prueba de restauración.
- [x] [03 - Monitorización con Uptime Kuma](03-monitorizacion-uptime-kuma/README.md): cuatro monitores, avisos por Telegram y prueba de caída real.
- [x] [04 - Logs centralizados con syslog](04-logs-centralizados-syslog/README.md): reenvío de los logs de la Pi al PC con rsyslog.
- [x] [05 - Reducir escrituras en la microSD](05-reducir-escrituras-sd/README.md): log2ram dimensionado después de medir.

## Qué he practicado

- Linux: servicios con systemd, usuarios y permisos, logs y tareas con cron.
- Redes: DNS, IP fija y comprobaciones con `nslookup`, `ipconfig` y `netstat`.
- Copias de seguridad con restauración probada.
- Monitorización y alertas con Uptime Kuma, Docker y Telegram.
- Logs centralizados con rsyslog y reducción de escrituras con log2ram.
- Documentación en Markdown y control de versiones con Git.

## Cómo está documentado

Cada carpeta sigue el mismo guion: objetivo, pasos con los comandos reales, resultado y capturas, problemas y soluciones, y qué aprendí.

## Qué no se publica

No se publican contraseñas, tokens ni claves, copias de seguridad, bases de datos de consultas DNS, ni archivos que contengan el hash de la contraseña de Pi-hole. Las capturas se revisan antes de subirlas.
