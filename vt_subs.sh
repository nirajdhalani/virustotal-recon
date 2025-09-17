#!/bin/bash
API_KEY="<Enter your virustotal apikey"
DOMAIN="example.com"
CURSOR=""
while :; do
  RESP=$(curl -s --request GET \
    --url "https://www.virustotal.com/api/v3/domains/$DOMAIN/subdomains?limit=40&cursor=$CURSOR" \
    --header "x-apikey: $API_KEY")
  echo "$RESP" | jq -r '.data[].id'
  CURSOR=$(echo "$RESP" | jq -r '.meta.cursor')
  [ "$CURSOR" == "null" ] && break
done
