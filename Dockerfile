FROM kuafuai/devopsgpt:latest
RUN sed -i 's|http://127.0.0.1:8081|http://192.168.60.30:8081|g' /app/frontend/static/js/coder.js
ENTRYPOINT ["/app/run.sh"]
