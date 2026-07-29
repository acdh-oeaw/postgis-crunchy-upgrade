FROM ghcr.io/acdh-oeaw/postgres-operator/crunchy-postgres-gis:15.18-3.3.10-main AS pg15
  USER root
  COPY copy-postgis-dependencies /usr/bin/
  RUN chmod a+x /usr/bin/copy-postgis-dependencies && /usr/bin/copy-postgis-dependencies /usr/pgsql-*/lib/postgis*.so /tmp/libs

# FROM registry.developers.crunchydata.com/crunchydata/crunchy-postgres-gis:ubi9-16.13-3.4-2610  AS pg16
#   USER root
#  COPY copy-postgis-dependencies /usr/bin/
#  RUN chmod a+x /usr/bin/copy-postgis-dependencies && /usr/bin/copy-postgis-dependencies /usr/pgsql-*/lib/postgis*.so /tmp/libs

FROM ghcr.io/acdh-oeaw/postgres-operator/crunchy-postgres-gis:17.10-3.5.6-main AS pg17
  USER root
  COPY copy-postgis-dependencies /usr/bin/
  RUN chmod a+x /usr/bin/copy-postgis-dependencies && /usr/bin/copy-postgis-dependencies /usr/pgsql-*/lib/postgis*.so /tmp/libs

FROM ghcr.io/acdh-oeaw/postgres-operator/crunchy-postgres-gis:18.4-3.6.3-main AS pg18
  USER root
  COPY copy-postgis-dependencies /usr/bin/
  RUN chmod a+x /usr/bin/copy-postgis-dependencies && /usr/bin/copy-postgis-dependencies /usr/pgsql-*/lib/postgis*.so /tmp/libs

FROM ghcr.io/acdh-oeaw/postgres-operator/crunchy-upgrade:18.4-main
  USER root
  COPY --from=pg15  /usr/pgsql-15/lib/postgis*.so  /usr/pgsql-15/lib/
  COPY --from=pg15  /tmp/libs  /tmp/libs
  COPY --from=pg17  /usr/pgsql-17/lib/postgis*.so  /usr/pgsql-17/lib/
  COPY --from=pg17  /tmp/libs  /tmp/libs
  COPY --from=pg18  /usr/pgsql-18/lib/postgis*.so  /usr/pgsql-18/lib/
  COPY --from=pg18  /tmp/libs  /tmp/libs
  RUN cp -n /tmp/libs/*  /lib64/
  USER 26