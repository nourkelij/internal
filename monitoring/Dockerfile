FROM prom/prometheus:v3.7.3
LABEL service="prometheus"

COPY ./prometheus.yml /etc/prometheus/prometheus.yml
COPY ./web-config.yml /etc/prometheus/web-config.yml

CMD  [ "--config.file=/etc/prometheus/prometheus.yml", \
       "--web.config.file=/etc/prometheus/web-config.yml", \
       "--storage.tsdb.path=/prometheus" ]
