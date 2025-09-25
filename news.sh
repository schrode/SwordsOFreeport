#!/bin/bash
#Utilizes toot to publish news & game events to Mastodon
#09/02/2024
date --iso-8601 >date.txt
value=$(<date.txt)
#echo "$value"
touch "$value".txt
cp /var/sfp-1.0.8/game/news/"$value".txt ./checknews.txt
#Clean up formatting for toot space-saving
#Oddly enough, this will need cleaned up
        sed -i 's/-=/ /' ./checknews.txt
        sed -i 's/=/ /' ./checknews.txt
        sed -i 's/-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-/ /' ./checknews.txt
        sed -i 's/`7/ /' ./checknews.txt
        sed -i 's/`7    =-=-=-=/ /' ./checknews.txt
        sed -i 's/`!/ /' ./checknews.txt
        sed -i 's/`&/ /' ./checknews.txt
        sed -i 's/`                            ~-~-~-~-~-~-~-~-~-~-~/ /' ./checknews.txt
        sed -i 's/=-=/ /' ./checknews.txt

#If no one has played or no new news, call it a day
#To Do:  Add random news, character stats/facts or funny one-offs for slow news days
if cmp -s ./checknews.txt ./todaysnews.txt
then
        return 2> /dev/null; exit
else
        cp ./checknews.txt ./todaysnews.txt
        #sed 's/\n/ /g' ./"$value".txt
        #echo "$value.txt is new - This Should Post"
        #Turn This Into A Cleaner Loop someday.
        #split "$value".txt -e -d -l 3
        split ./todaysnews.txt -d -e -b 500
        #toot=$(<x02)
        #toot post -v public "$toot #SwordsOfFreeport"
        #If Exist for x01 in case the mastodon post is more than 1 toot long
        toot=$(<x02)
        toot post -v public "$toot #SwordsOfFreeport"
        toot=$(<x01)
        toot post -v public "$toot #SwordsOfFreeport"
        toot=$(<x00)
        toot post -v public "$toot #SwordsOfFreeport"
fi
        #test -f /home/SoFUser/x00; then
        rm /home/SoFUser/x0*

