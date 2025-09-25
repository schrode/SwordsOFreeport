#SoF Character Backup Script
#3-28-2024
#/bin/bash
tar -c /home/SofUser/characters.tar /var/sfp-1.0.8/game/characters/*.dat
cp /home/SofUser/characters.tar /var/freeport/backups/
date >> /home/SofUser/backup.log
