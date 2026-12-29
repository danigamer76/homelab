# 04 - Logs centralizados con syslog

## Objetivo
Que la Pi envíe sus logs del sistema al PC para no guardarlos solo en la microSD.

## Entorno
- Emisor: rsyslog en la Raspberry Pi
- Receptor: un servidor syslog gratuito para Windows (por ejemplo Visual Syslog Server)
- IP fija (o reserva en el router) para el PC

## Pasos
> RELLENA con lo que hiciste de verdad.

1. IP fija del PC:
2. Programa receptor instalado y protocolo que acepta (TCP o UDP):
3. Regla en el cortafuegos de Windows para el puerto 514:
4. Configuración en la Pi: ver [`50-remoto.conf`](50-remoto.conf)
5. Reinicio de rsyslog: `sudo systemctl restart rsyslog`

## Verificación
En la Pi:
```
logger "prueba homelab"
```
> RELLENA: confirma que el mensaje aparece en el PC y adjunta captura.

## Qué no envío
El registro de consultas DNS de Pi-hole, porque muestra la navegación de toda la casa.

## Problemas y soluciones
> RELLENA.

## Qué aprendí
> RELLENA.
