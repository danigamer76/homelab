# 04 - Logs centralizados con syslog

## Objetivo
Que la Pi envíe sus logs del sistema al PC para no guardarlos solo en la microSD.

## Entorno
- Emisor: rsyslog en la Raspberry Pi
- Receptor: un servidor syslog gratuito para Windows (por ejemplo Visual Syslog Server)
- IP fija (o reserva en el router) para el PC

## Pasos
1. IP fija del PC: `192.168.1.113` (configurada a mano en Windows).
2. Receptor: Visual Syslog Server 1.6.4, que escucha en el puerto 514 por UDP y TCP.
3. En la Pi, rsyslog no venía instalado. Lo instalé con `sudo apt update && sudo apt install -y rsyslog`.
4. Archivo `/etc/rsyslog.d/50-remoto.conf` con la línea `*.* @@192.168.1.113:514` (TCP).
5. Validé la configuración con `sudo rsyslogd -N1` y reinicié con `sudo systemctl restart rsyslog`.

## Verificación
- Con `logger "prueba homelab"` en la Pi, el mensaje apareció en el receptor.
- `netstat` en la Pi muestra la conexión establecida con `192.168.1.113:shell` (puerto 514).
- Horas después llegaron solos los mensajes de `logrotate` y `dpkg-db-backup`.
- No aparecen consultas DNS en el receptor.

![Mensajes recibidos en Visual Syslog Server](../images/syslog-receptor-mensajes.png)

## Limitaciones
- El syslog por TCP va sin cifrar. Es aceptable dentro de mi red doméstica.
- Si mi PC está apagado, esos mensajes no se envían y no los recupera después (no he configurado una cola). La Pi conserva sus logs locales.
- Visual Syslog Server no se actualiza desde 2016. Lo uso solo en la red local.
- El programa guarda los mensajes en archivos en mi PC: no se suben a Git y conviene revisar su rotación para que no crezcan sin límite.

## Qué no envío
El registro de consultas DNS de Pi-hole, porque muestra la navegación de toda la casa.

## Problemas y soluciones
- **rsyslog no estaba instalado en la Pi.** Las versiones recientes de Raspberry Pi OS guardan los logs solo en el journal de systemd, sin rsyslog. Lo instalé con `apt` antes de crear el archivo de reenvío.

## Qué aprendí
- Centralizar logs permite ver lo que pasa en un servidor sin entrar en él, y conservarlo si la tarjeta de la Pi falla.
- Una configuración se valida antes de reiniciar el servicio (`rsyslogd -N1`).
- Comprobé que funcionaba de tres formas: un mensaje de prueba con `logger`, la conexión en `netstat` y los mensajes automáticos que llegaron después.
- Es mejor decidir qué no enviar: el registro de consultas DNS de Pi-hole revela todo lo que navega mi casa, así que no lo reenvío.
