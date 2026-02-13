#!/bin/bash

API_URL="https://api.github.com"

STATUS=$(curl -o /dev/null -s -w "%{http_code}\n" $API_URL)

TIME=$(curl -o /dev/null -s -w "%{time_total}\n"  $API_URL)

NOW=$(date)

if [ "$STATUS" -eq 200 ]; then

    MESSAGE="$NOW - API is up | status: $STATUS | TIME: $TIME SEC"

else

    MESSAGE="$NOW -API is down | Status: $STATUS"

fi


echo "$MESSAGE"

echo "$MESSAGE" >> api-monitor.log