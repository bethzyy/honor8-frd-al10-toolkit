for s in ddrtest stop_ddrtest shlogd bastetd octty oam_hisi hsgnss agnsscontrol supl20clientd watchlssd fm_server_hisi telemntncat hisi_bfg ril-daemon1 check_root mapper kmemleak_debug preparesdservice defaultcrypto encrypt uncrypt logcat_service logcatd shex; do
  echo "svc $s = $(getprop init.svc.$s)"
done
echo "--- readable (md5sum) :"
for b in /system/bin/shs /system/bin/bastetd /system/bin/octty /system/bin/oam_hisi /system/bin/agnsscontrol /system/bin/supl20clientd /system/xbin/watchlssd /system/bin/fm_server_hisi /system/bin/shex /sbin/kmsgcat /sbin/logctl_service /system/bin/mappersh /system/bin/logcat /system/bin/sh; do
  md5sum $b 2>&1
done
echo "--- ls -l:"
ls -l /system/bin/shs /system/bin/bastetd /system/bin/octty /system/bin/oam_hisi /system/bin/agnsscontrol /system/bin/supl20clientd /system/xbin/watchlssd /system/bin/fm_server_hisi /system/bin/shex 2>&1
echo "--- props:"
getprop setup_hi110x_modules
getprop bastet.service.enable
getprop sys.shlogd
getprop vold.decrypt
getprop sys.boot_completed
echo "--- property_contexts:"
ls -l /property_contexts 2>&1
grep -E 'shlogd|bastet|setup_hi|vold\.decrypt|debug\.rt' /property_contexts 2>&1 | head
