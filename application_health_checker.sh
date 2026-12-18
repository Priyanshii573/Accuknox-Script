URL="${1:-https://example.com}"
LOG_FILE="application_health.log" 

echo "======================================="
echo "          APPLICATION HEALTH CHECK"
echo "======================================="

HTTP_STATUS=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")
CURL_EXIT=$?

if [ "$CURL_EXIT" -eq 0 ] && [ "$HTTP_STATUS" -ge 200 ] && [ "$HTTP_STATUS" -lt 400 ]; then
   STATUS="UP"
   echo "Application Status: UP"
   echo "HTTP Status Code: $HTTP_STATUS"
else
   STATUS="DOWN"
   echo "Application Status: DOWN"
   echo "HTTP Status Code: ${HTTP_STATUS:-000}"
   echo "Alert: Application is unavailable or not responding."
fi

{
   echo "==== $(date) ===="
   echo "URL: $URL"
   echo "Status: $STATUS"
   echo "HTTP Status: ${HTTP_STATUS:-000}"
   echo
} >> "$LOG_FILE"

echo "Report saved to $LOG_FILE" 
  
