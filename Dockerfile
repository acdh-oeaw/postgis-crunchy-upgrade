FROM registry.developers.crunchydata.com/crunchydata/crunchy-postgres-gis:ubi9-16.13-3.4-2610  AS pg16
  USER root
  COPY copy-postgis-dependencies /usr/bin/
  RUN chmod a+x /usr/bin/copy-postgis-dependencies && /usr/bin/copy-postgis-dependencies /usr/pgsql-*/lib/postgis*.so /tmp/libs

FROM registry.developers.crunchydata.com/crunchydata/crunchy-postgres-gis:ubi9-17.9-3.6-2610  AS pg17
  USER root
  COPY copy-postgis-dependencies /usr/bin/
  RUN chmod a+x /usr/bin/copy-postgis-dependencies && /usr/bin/copy-postgis-dependencies /usr/pgsql-*/lib/postgis*.so /tmp/libs

FROM registry.developers.crunchydata.com/crunchydata/crunchy-postgres-gis:ubi9-18.3-3.6-2610  AS pg18
  USER root
  COPY copy-postgis-dependencies /usr/bin/
  RUN chmod a+x /usr/bin/copy-postgis-dependencies && /usr/bin/copy-postgis-dependencies /usr/pgsql-*/lib/postgis*.so /tmp/libs

FROM registry.developers.crunchydata.com/crunchydata/crunchy-upgrade:ubi9-18.3-2610
  USER root
  COPY --from=pg16  /usr/pgsql-16/lib/postgis*.so  /usr/pgsql-16/lib/
  COPY --from=pg16  /tmp/libs  /tmp/libs
  COPY --from=pg17  /usr/pgsql-17/lib/postgis*.so  /usr/pgsql-17/lib/
  COPY --from=pg17  /tmp/libs  /tmp/libs
  COPY --from=pg18  /usr/pgsql-18/lib/postgis*.so  /usr/pgsql-18/lib/
  COPY --from=pg18  /tmp/libs  /tmp/libs
  RUN cp -n /tmp/libs/*  /lib64/
  USER 26