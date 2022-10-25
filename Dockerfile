FROM python:3.11.0-alpine3.16

RUN /sbin/apk add --no-cache libpq libxslt
RUN /usr/sbin/adduser -g python -D python

USER python
RUN /usr/local/bin/python -m venv /home/python/venv

COPY --chown=python:python requirements.txt /home/python/informatica-catalog-api/requirements.txt
RUN /home/python/venv/bin/pip install --no-cache-dir --requirement /home/python/informatica-catalog-api/requirements.txt

ENV PATH="/home/python/venv/bin:${PATH}" \
    PYTHONDONTWRITEBYTECODE="1" \
    PYTHONUNBUFFERED="1" \
    TZ="Etc/UTC" \
    VERSION="2020.5"

LABEL org.opencontainers.image.authors="William Jackson <wjackson@informatica.com>" \
      org.opencontainers.image.version="${VERSION}"

COPY --chown=python:python get-catalog-statistics.py /home/python/informatica-catalog-api/get-catalog-statistics.py
