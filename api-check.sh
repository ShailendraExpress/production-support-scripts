#!/bin/bash

API_URL="https://api.githufb.com"

STATUS=$(curl -o /dev/null -s -w "%{http_code}\n" $API_URL)

if [ "$STATUS" -eq 200 ]; then
 echo "API is up"

else 
    echo "API is down - Status: $STATUS"


fi 