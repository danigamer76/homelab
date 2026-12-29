# Homelab con Raspberry Pi Zero 2 W

Proyecto personal para practicar administración de sistemas, redes y monitorización en casa. Cada carpeta documenta una práctica: qué hice, cómo, qué falló y qué aprendí.

## Entorno

- Raspberry Pi Zero 2 W (512 MB de RAM), Raspberry Pi OS: **RELLENA versión**
- PC de sobremesa con Windows 11 Pro (monitorización y recepción de logs)
- Router doméstico: **RELLENA modelo si quieres**

## Proyectos

- [x] [01 - Pi-hole (DNS local con filtrado)](01-pihole/README.md)
- [ ] [02 - Copias de seguridad y restauración](02-copias-de-seguridad/README.md)
- [ ] [03 - Monitorización con Uptime Kuma](03-monitorizacion-uptime-kuma/README.md)
- [ ] [04 - Logs centralizados con syslog](04-logs-centralizados-syslog/README.md)
- [ ] [05 - Reducir escrituras en la microSD](05-reducir-escrituras-sd/README.md)

Marca cada casilla solo cuando la práctica esté hecha y documentada.

## Cómo está documentado

Cada carpeta sigue el mismo guion: objetivo, pasos (con los comandos reales), resultado y capturas, problemas y soluciones, y qué aprendí.

## Antes de subir nada (seguridad)

- No subas contraseñas, tokens (Telegram, SMTP, API) ni claves privadas.
- No subas archivos de configuración que contengan el hash de la contraseña de Pi-hole (por ejemplo `setupVars.conf` o `pihole.toml`, según la versión).
- No subas copias de seguridad (`.tar.gz`, exportaciones de Teleporter) ni bases de datos de consultas DNS: muestran lo que navega tu casa.
- Revisa las capturas: tapa IP públicas, nombre y clave de la WiFi, y nombres de dispositivos.
- Mira `git status` y `git diff` antes de cada commit.
- Si subes un secreto por error, cámbialo de inmediato. Borrarlo del repositorio no basta, porque queda en el historial.
