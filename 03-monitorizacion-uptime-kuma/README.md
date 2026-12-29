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
|--------|------|----------|-----------|-----------|
| PING - 192.168.1.111 | Ping | 192.168.1.111 | 60 s | Telegram |
| TCP Port - 192.168.1.111 | TCP | 192.168.1.111, puerto 53 | 60 s | Telegram |
| DNS - ejemplo.com | DNS | ejemplo.com, servidor DNS 192.168.1.111 | 60 s | Telegram |
| HTTP(s) - http://192.168.1.111/admin | HTTP(s) | http://192.168.1.111/admin | 60 s | Telegram |

Reintentos antes de avisar: 2. El aviso se envía a un bot de Telegram propio. El token del bot no está en este repositorio.

![Panel de Uptime Kuma](../images/uptime-kuma-monitores.png)

## Prueba de alerta
La prueba deja la red sin DNS unos minutos, así que la hice cuando no molestaba.
1. En la Pi: `sudo systemctl stop pihole-FTL` a las 22:43.
2. Pasaron a rojo tres monitores: DNS, HTTP(s) y TCP Port. El Ping se mantuvo en verde, porque la Pi seguía encendida.
3. Arranqué el servicio con `sudo systemctl start pihole-FTL` a las 22:48.

| Monitor | Aviso de caída | Aviso de recuperación |
|---------|----------------|-----------------------|
| HTTP(s) | 22:47 | 22:48 |
| TCP Port | 22:48 | 22:49 |
| DNS | 22:48 | 22:48 |

![Avisos de Telegram durante la prueba](../images/uptime-kuma-telegram-alertas.jpeg)

## Problemas y soluciones
- **Docker no arrancaba el contenedor.** El primer `docker run` dio `failed to connect to the docker API`. El motor de Docker no estaba en marcha: abrí Docker Desktop, esperé a que arrancara, comprobé con `docker info` y repetí el comando. Después activé el inicio automático de Docker Desktop, para que Uptime Kuma vuelva solo tras reiniciar el PC.
- **Elegir la base de datos.** Al abrir la interfaz pedía elegir entre SQLite, MariaDB integrada o MariaDB externa. Elegí SQLite porque es la recomendada para instalaciones pequeñas, como las cuatro comprobaciones que tengo.
- **El aviso podía depender de lo que se monitoriza.** Mi PC tiene la Pi como DNS principal, así que si la Pi cae, el contenedor podría no resolver `api.telegram.org` y no avisar justo cuando hace falta. En la prueba real los avisos llegaron con la Pi parada. Mi PC tiene además el router como DNS secundario, lo que probablemente lo explica, aunque no lo he comprobado.

## Limitaciones
- Solo vigila mientras mi PC está encendido y con el contenedor en marcha.
- Si falla la red de mi casa, no puedo distinguir si cae la Pi o cae mi PC.

## Qué aprendí
- Con cuatro monitores sobre la misma máquina (ping, puerto, DNS y web) se ve en qué capa falla algo. En mi prueba, con la Pi encendida, cayeron el puerto 53, el DNS y la web, mientras el ping seguía bien, y eso apunta a que el servicio está parado y no la máquina.
- Una alerta solo vale si se prueba de verdad. Hasta que paré el servicio no supe que el aviso llegaba con la Pi caída.
- Un monitor no debería depender de aquello que vigila. Aquí lo vigilado era mi propio DNS.
- Los avisos llegan por cambio de estado, uno al caer y otro al recuperarse, no por cada comprobación.
- Este montaje solo funciona con el PC encendido. Para una vigilancia continua haría falta un equipo que esté siempre en marcha.