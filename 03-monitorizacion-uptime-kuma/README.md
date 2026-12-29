# 03 - Monitorización con Uptime Kuma

## Objetivo
Vigilar la Raspberry Pi desde el PC y recibir un aviso cuando algo falle, sin cargar la Pi.

## Entorno
- Uptime Kuma en el PC con Windows 11 Pro, sin Docker
- Requisitos: Node.js 20.4 o superior, Git y pm2 (para dejarlo en segundo plano)

## Instalación
> RELLENA con los pasos reales y las versiones que instalaste.

## Monitores creados

| Nombre | Tipo | Objetivo | Intervalo | Aviso por |
|---|---|---|---|---|
| RELLENA | Ping | IP de la Pi | RELLENA | RELLENA |
| RELLENA | TCP | IP de la Pi, puerto 53 | RELLENA | RELLENA |
| RELLENA | DNS | Un dominio, servidor = IP de la Pi | RELLENA | RELLENA |
| RELLENA | HTTP | Web de Pi-hole | RELLENA | RELLENA |

## Prueba de alerta
Aviso: esta prueba deja la red sin DNS unos minutos. Hazla cuando no moleste.
1. En la Pi: `sudo systemctl stop pihole-FTL`
2. Anotar la hora en que se para y la hora en que llega el aviso.
3. Volver a arrancarlo: `sudo systemctl start pihole-FTL`

| Se paró a las | Llegó el aviso a las | Cuánto tardó |
|---|---|---|
| RELLENA | RELLENA | RELLENA |

## Problemas y soluciones
> RELLENA.

## Qué aprendí
> RELLENA.
