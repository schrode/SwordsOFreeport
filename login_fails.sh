#/bin/bash
#12/11/2023
#Quick&Dirty check to see ssh login tries
sudo cat /var/log/auth.log | grep --color=auto "not listed in AllowUsers"

