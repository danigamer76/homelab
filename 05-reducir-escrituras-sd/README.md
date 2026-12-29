# 05 - Reducir escrituras en la microSD

## Objetivo
Alargar la vida de la tarjeta de la Pi escribiendo menos en ella.

## Medidas
- [x] [log2ram](https://github.com/azlux/log2ram): guarda `/var/log` en memoria y lo vuelca a la tarjeta cada cierto tiempo.
- [x] Logs remotos al PC (ver [proyecto 04](../04-logs-centralizados-syslog/README.md)).

## Antes
`/var/log` ocupaba 29 MB en la tarjeta, de los que 29 MB eran de `/var/log/pihole`. El journal ocupaba 4,8 MB.

## Decisión de tamaño
El tamaño por defecto (40 MB) dejaba poco margen, porque Pi-hole rota su log cada medianoche y conserva el anterior sin comprimir, con lo que el pico diario estimado ronda los 50-60 MB. Elegí 100 MB. Es una tmpfs: solo ocupa la RAM que se va usando.

## Pasos
Hecho el 29/12/2026.

1. **Medir antes de instalar.** En la Pi:
   ```
   sudo du -sh /var/log
   sudo du -sh /var/log/* | sort -h | tail -5
   journalctl --disk-usage
   df -h /var/log
   sudo ls -lh /var/log/pihole
   ```
   Resultado: `/var/log` ocupaba 29 MB, todos de `/var/log/pihole`. El journal ocupaba 4,8 MB, y `/var/log` estaba en la propia tarjeta. El `pihole.log` del día anterior pesaba 21 MB sin comprimir.
2. **Limitar el journal.** Añadí `SystemMaxUse=20M` en `/etc/systemd/journald.conf`.
3. **Instalar log2ram** desde el repositorio oficial del autor (azlux), con `rsync`:
   ```
   echo "deb [signed-by=/usr/share/keyrings/azlux-archive-keyring.gpg] http://packages.azlux.fr/debian/ bookworm main" | sudo tee /etc/apt/sources.list.d/azlux.list
   sudo wget -O /usr/share/keyrings/azlux-archive-keyring.gpg https://azlux.fr/repo.gpg
   sudo apt update
   sudo apt install -y rsync log2ram
   ```
4. **Ajustar el tamaño.** En `/etc/log2ram.conf` dejé `SIZE=100M` (ver "Decisión de tamaño").
5. **Reiniciar** con `sudo reboot`.
6. **Verificar:**
   ```
   systemctl status log2ram --no-pager
   df -h | grep log2ram
   mount | grep log2ram
   systemctl status pihole-FTL rsyslog --no-pager
   pgrep -a pihole-FTL
   logger "prueba log2ram"
   ```
   El mensaje `prueba log2ram` llegó al receptor de logs de mi PC.

## Resultado
Tras instalar log2ram con APT y reiniciar, `/var/log` es un `tmpfs` de 100 MB (`df -h` muestra `log2ram 100M 30M 71M 30% /var/log`). Después del reinicio, `pihole-FTL` y `rsyslog` arrancaron correctamente y `pgrep` mostró un único proceso de FTL.

## Problemas y soluciones
- **Tamaño por defecto insuficiente.** El log de Pi-hole del día anterior pesaba 21 MB sin comprimir y se rota a medianoche, así que el pico diario estimado ronda los 50-60 MB. Subí el tamaño de 40 a 100 MB.
- **rsyslog no conectaba al arrancar.** El log del servicio mostró `Network is unreachable` hacia el PC, porque la WiFi de la Pi aún no estaba levantada. Se reanudó solo unos 40 segundos después. Los mensajes de esos segundos no llegaron al PC.
- **Edité la configuración antes de instalar.** Abrí `/etc/log2ram.conf` para poner el tamaño, pero el archivo se crea al instalar el paquete y estaba vacío. Corregí el orden: instalé el paquete y fijé después `SIZE=100M` en el archivo que generó.

## Pendiente de verificar
- Ocupación de `/var/log` justo antes de medianoche (pico diario). Anotar el porcentaje.

## Mejoras futuras
- Reducir los días que Pi-hole conserva su base de datos de consultas, que sigue en `/etc/pihole` y no la cubre log2ram.

## Qué aprendí
- Antes de limitar un volumen en RAM hay que medir qué ocupa y cuándo es el pico, no solo el tamaño actual.
- log2ram reduce las escrituras de logs en la microSD, pero no las de la base de datos de Pi-hole, que sigue en `/etc/pihole`.
- Un servicio que envía datos por red debe tolerar que la red no esté lista al arrancar: rsyslog reintentó y se recuperó solo.
- Un reinicio completo es una prueba real de todo el montaje: monitores, avisos y reenvío de logs.
