echo "--- start_110x:"
ls -lZ /system/bin/start_110x_service.sh 2>&1
head -c 200 /system/bin/start_110x_service.sh 2>&1 | head -5
echo "--- restart-sdcardfs / triggers:"
grep -rn -E 'on (restart-sdcardfs|start_main_class|start_other_action|data_ready|start_latestart_class)' /init*.rc 2>&1
grep -rn -A6 'on restart-sdcardfs' /init*.rc 2>&1 | head -20
echo "--- class of stopped services:"
for s in $(getprop | grep 'init.svc.' | sed -n 's/^\[init.svc.\(.*\)\]: \[\(.*\)\]/\1:\2/p'); do
  n=${s%%:*}; st=${s##*:}
  [ "$st" = "running" ] && continue
  grep -h -A3 "^service $n " /init*.rc 2>/dev/null | grep -E '^service|class|disabled|seclabel|user' | tr '\n' ' '; echo
done 2>/dev/null | head -80
echo "--- mksh:"
ls -l /system/bin/mksh /system/bin/sh 2>&1
echo "--- shell_data_file exec by init? (try later via policy)"
