
#!/bin/bash
set -u

echo "Configuring Nginx..."

# Replace only ${PORT}; preserve Nginx variables such as $http_upgrade.
envsubst '${PORT}' < /etc/nginx/templates/nginx.conf.template > /etc/nginx/conf.d/default.conf

nginx -t

echo "Starting Spring Boot on internal port 3000..."
java -Dserver.port=3000 -jar /app/app.jar &
JAVA_PID=$!

echo "Starting Nginx on Render's public port ${PORT}..."
nginx -g 'daemon off;' &
NGINX_PID=$!

cleanup() {
    echo "Stopping services..."
    kill "$JAVA_PID" "$NGINX_PID" 2>/dev/null || true
    wait "$JAVA_PID" 2>/dev/null || true
    wait "$NGINX_PID" 2>/dev/null || true
}

trap cleanup SIGTERM SIGINT

# Stop the container if either service exits.
wait -n "$JAVA_PID" "$NGINX_PID"
STATUS=$?

cleanup
exit "$STATUS"
