#!/bin/sh
timestamp="`/home/johnmap007/red-team/cipher/regress/timestamp`"
logfile="/home/johnmap007/red-team/cipher/regress/log/${timestamp}.sshd.$$.log"
rm -f /home/johnmap007/red-team/cipher/regress/sshd.log
touch $logfile
test -z "" || chown johnmap007 $logfile
ln -f -s ${logfile} /home/johnmap007/red-team/cipher/regress/sshd.log
echo "Executing: /home/johnmap007/red-team/cipher/sshd $@" log ${logfile} >>/home/johnmap007/red-team/cipher/regress/regress.log
echo "Executing: /home/johnmap007/red-team/cipher/sshd $@" >>${logfile}
exec /home/johnmap007/red-team/cipher/sshd -E${logfile} "$@"
