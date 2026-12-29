# 01 - Pi-hole en Raspberry Pi Zero 2 W

## Objetivo
Tener un servidor DNS local que filtre dominios de publicidad y rastreo en toda la red doméstica.

## Entorno
- Hardware: Raspberry Pi Zero 2 W
- Sistema: Debian GNU/Linux 12 (bookworm), arm64
- Versión de - Pi-hole: core v6.7, web v6.6.2, FTL v6.9.1 (comprobado el 25/12/2026)
- Nombre del equipo: pi2Whole

## Pasos
> Instalado en `JUNIO/2026`. `Documentado el 22/12/2026 a partir del estado actual de la Pi.`

1. **Instalación:** 
    Una vez instalado el SO para el funcionamiento de la Raspberry, desde la propia pagina de pi-hole mediante el comando
    `curl -sSL https://install.pi-hole.net | bash`
2. **IP fija de la Pi (en el router o en la propia Pi):**
    La Raspberry tiene la IP Fija `192.168.1.111`, que esta reservada en el router. La comprobe con `hostname -I`
3. **Cómo usan la Pi los dispositivos:** 
    Mi PC (con IP fija y DNS manual) usa la Pi como único servidor DNS, configurado a mano en el adaptador Ethernet de Windows. Lo comprobé con `ipconfig /all` y `nslookup`. Para los demás dispositivos de la red: [PENDIENTE: revisar la lista de clientes del panel de Pi-hole y el DNS que reparte el router].
4. **Listas de bloqueo añadidas:**
    Actualmente uso la lista por defecto de pi-hole

## Cómo comprobar que funciona
Desde mi PC con Windows, preguntando directamente a la Pi (192.168.1.111):

1. `nslookup ejemplo.com 192.168.1.111`
   - Esperado: que la Pi resuelva un dominio normal.
   - Obtenido: respondió `pi.hole` con las direcciones 3.33.251.168 y 15.197.225.128.
2. `nslookup doubleclick.net 192.168.1.111`
   - Esperado: que lo bloquee, porque es un dominio de publicidad.
   - Obtenido: devolvió `0.0.0.0` y `::`, es decir, bloqueado.
3. Comparación: el mismo dominio, preguntando a Google (8.8.8.8), devolvió direcciones reales (por ejemplo 172.217.171.46). Así se ve que el bloqueo lo hace Pi-hole.

Resultado: Pi-hole funciona como servidor DNS y bloquea dominios de publicidad. Comprobado el `24/12/2026`.

## Copia de la configuración
Se exporta desde la interfaz web (Ajustes, Teleporter). **No subas ese archivo a Git.**

## Actualización
Actualicé Pi-hole el 25/12/2026 con `sudo pihole -up`, tras exportar la configuración con Teleporter. Las versiones nuevas corrigen 21 avisos de seguridad publicados el 20/12/2026.

| Componente | Antes  | Después |
|------------|--------|---------|
| Core       | v6.4.2 | v6.7    |
| Web        | v6.5.1 | v6.6.2  |
| FTL        | v6.6.2 | v6.9.1  |

Comprobé con `pihole -v` que las tres coinciden con las últimas versiones, con `systemctl status pihole-FTL` que el servicio arrancó, y con `nslookup` que la Pi sigue resolviendo `ejemplo.com` y bloqueando `doubleclick.net` (`0.0.0.0`). El proceso terminó sin incidencias.

## Problemas y soluciones
- **Mi PC no usaba Pi-hole.** Al probar `nslookup ejemplo.com` sin indicar servidor, respondía `dns.google` (8.8.8.8). Con `ipconfig /all` vi que el adaptador Ethernet tenía IP y DNS manuales (8.8.8.8 y 1.1.1.1), sin DHCP. Cambié el DNS del adaptador a la IP de la Pi. Después, `nslookup ejemplo.com` respondió `pi.hole` y `nslookup doubleclick.net` devolvió `0.0.0.0`, es decir, bloqueado.
- **Filtros de terceros en Domains.** Había unas 50 entradas (17 regex de bloqueo, 15 regex de permitido y 18 permitidas exactas) que no eran de Pi-hole. [ORIGEN: Fueron añadidas por mi mismo el mismo dia que instale el sistema pi-hole, con la esperanza de abarcar mas dominios publicitarios, pero acabe empeorando la navegacion de los usuarios de mi casa]. Las eliminé primero las regex de bloqueo y después las de permitido, para volver a la configuración por defecto. Comprobé con `nslookup` que el bloqueo base sigue funcionando.
- **Cambio de Usuario** Como estuvo mucho tiempo en deshuso, no recordaba correctamente el usuario que asigne a la raspberry asi que decidi asignarle un nombre mas reconocible `pi2whole`

## Qué aprendí
- Pi-hole actúa como servidor DNS de la red: si un dispositivo no lo tiene configurado, se salta el filtro. Mi PC usaba 8.8.8.8 a mano y no pasaba por la Pi, y lo descubrí al comprobar con `nslookup`, preguntando primero a la Pi y luego sin indicar servidor.
- Probar con `nslookup` y comparar la respuesta de la Pi con la de un DNS público demuestra que el bloqueo lo hace Pi-hole, no solo que "parece que funciona".
- Añadir listas y filtros regex de terceros sin probarlos uno a uno es mala idea: son agresivos, pueden dar falsos positivos y luego cuesta saber qué hace cada cosa. Al limpiarlos aprendí a borrar primero los filtros de bloqueo y después las excepciones.
- Perdí el usuario de SSH porque no lo había documentado. Desde entonces apunto los datos de acceso en un lugar seguro y documento cada cambio.
- Antes de actualizar un servicio del que depende toda la red, hay que exportar la configuración y comprobar después que sigue funcionando.
- La próxima vez haré una copia de la configuración antes de tocar nada.
