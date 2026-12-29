# 03 - Monitorización con Uptime Kuma

## Objetivo
Vigilar la Raspberry Pi desde mi PC y recibir un aviso cuando algo falle, sin cargar la Pi.

## Entorno
- Uptime Kuma en el PC con Windows 11 Pro, en un contenedor Docker (Docker Desktop).
- Imagen: `louislam/uptime-kuma:2`.
- Base de datos: SQLite, la opción recomendada para instalaciones pequeñas.
- Interfaz en `http://localhost:3001`.

## Instalación
```
docker run -d --restart=unless-stopped -p 3001:3001 -v uptime-kuma:/app/data --name uptime-kuma louislam/uptime-kuma:2
```
Activé en Docker Desktop el arranque al iniciar sesión, para que Uptime Kuma vuelva solo al reiniciar el PC. Los datos quedan en el volumen `uptime-kuma`.

## Monitores creados

| Nombre | Tipo | Objetivo | Intervalo | Aviso por |
|---|---|---|---|---|
| Ping - Pi | Ping | 192.168.1.111 | 60 s | Pendiente |
| TCP - Pi puerto 53 | TCP | 192.168.1.111:53 | 60 s | Pendiente |
| DNS - ejemplo.com | DNS | ejemplo.com, servidor 192.168.1.111 | 60 s | Pendiente |
| HTTP - Pi-hole web | HTTP | http://192.168.1.111/admin | 60 s | Pendiente |

![Panel de Uptime Kuma](../images/uptime-kuma-monitores.png)

## Prueba de alerta
**Pendiente.** Falta configurar el aviso (Telegram o correo) y parar `pihole-FTL` unos minutos para comprobar que llega.

## Problemas y soluciones
- Al ejecutar `docker run` por primera vez dio `failed to connect to the docker API`: el motor de Docker no estaba arrancado. Abrí Docker Desktop, esperé a que arrancara, comprobé con `docker info` y repetí el comando.

## Qué aprendí
> Pendiente: lo escribo cuando termine la prueba de alerta.