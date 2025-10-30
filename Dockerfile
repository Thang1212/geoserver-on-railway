# =========================
# GeoServer on Railway
# Based on kartoza/geoserver:2.24.2
# =========================

FROM kartoza/geoserver:2.24.2

# --- ENVIRONMENT ---
ENV GEOSERVER_ADMIN_USER=admin
ENV GEOSERVER_ADMIN_PASSWORD=geoserver
ENV JAVA_OPTS="-Xms512m -Xmx1024m"
ENV GEOSERVER_DATA_DIR=/opt/geoserver/data_dir
ENV GEOSERVER_LOG_LOCATION=${GEOSERVER_DATA_DIR}/logs/geoserver.log

# --- COPY LOCAL DATA (optional) ---
# Nếu bạn có sẵn folder geoserver_data trên repo của mình
# chứa workspace/style/config, bạn có thể copy nó vào image:
COPY ./geoserver_data ${GEOSERVER_DATA_DIR}

# --- EXPOSE PORT ---
EXPOSE 8080

# --- START GEOSERVER ---
CMD ["catalina.sh", "run"]

