# 01 - Pi-hole en Raspberry Pi Zero 2 W

## Objetivo
Tener un servidor DNS local que filtre dominios de publicidad y rastreo en toda la red doméstica.

## Entorno
- Hardware: Raspberry Pi Zero 2 W
- Sistema: Debian GNU/Linux 12 (bookworm), arm64
- Versión de - Pi-hole: core v6.7, web v6.6.2, FTL v6.9.1 (comprobado el 25/12/2026)
- Nombre del equipo: pi2Whole

## Pasos
1. **Instalación:** Tras instalar el sistema operativo en la Raspberry, instalé Pi-hole con el instalador oficial de su página:
   `curl -sSL https://install.pi-hole.net | bash`
2. **IP fija de la Pi:** La Raspberry tiene la IP fija `192.168.1.111`, reservada en el router. La comprobé con `hostname -I`.
3. **Cómo usa la Pi mi PC:** Mi PC (con IP fija) tiene la Pi como servidor DNS principal, configurado a mano en el adaptador Ethernet de Windows. `ipconfig /all` muestra además la dirección IPv6 del router como DNS secundario. Lo comprobé con `ipconfig /all` y `nslookup`.
4. **Listas de bloqueo:** Uso la lista por defecto de Pi-hole (StevenBlack).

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
Se exporta desde la interfaz web (Ajustes, Teleporter). Ese archivo no se sube a Git.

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
- **Filtros de terceros en Domains.** Había unas 50 entradas (17 regex de bloqueo, 15 regex de permitido y 18 permitidas exactas) que no eran de Pi-hole. Las añadí yo mismo el día que instalé Pi-hole, con la esperanza de bloquear más dominios de publicidad, pero acabé empeorando la navegación de los usuarios de mi casa. Eliminé primero las regex de bloqueo y después las de permitido, para volver a la configuración por defecto. Comprobé con `nslookup` que el bloqueo base sigue funcionando.
- **Cambio de usuario.** Como la Pi estuvo mucho tiempo sin usarse, no recordaba el usuario de SSH que le había asignado. Lo recuperé y pasé a un nombre más reconocible, `pi2whole`: el usuario antiguo ya no existe y `sudo` funciona con el nuevo.

## Qué aprendí
- Pi-hole actúa como servidor DNS de la red: si un dispositivo no lo tiene configurado, se salta el filtro. Mi PC usaba 8.8.8.8 a mano y no pasaba por la Pi, y lo descubrí al comprobar con `nslookup`, preguntando primero a la Pi y luego sin indicar servidor.
- Probar con `nslookup` y comparar la respuesta de la Pi con la de un DNS público demuestra que el bloqueo lo hace Pi-hole, no solo que "parece que funciona".
- Añadir listas y filtros regex de terceros sin probarlos uno a uno es mala idea: son agresivos, pueden dar falsos positivos y luego cuesta saber qué hace cada cosa. Al limpiarlos aprendí a borrar primero los filtros de bloqueo y después las excepciones.
- Perdí el usuario de SSH porque no lo había documentado. Desde entonces apunto los datos de acceso en un lugar seguro y documento cada cambio.
- Antes de actualizar un servicio del que depende toda la red, hay que exportar la configuración y comprobar después que sigue funcionando.