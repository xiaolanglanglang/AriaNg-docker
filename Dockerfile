FROM nginx:1.31.11-alpine

WORKDIR /usr/share/nginx/html

ENV ARIA2_ADDRESS=http://localhost:6800/jsonrpc

RUN rm -rf * \
    && wget https://github.com/mayswind/AriaNg/releases/download/1.3.15/AriaNg-1.3.15.zip -O AriaNg.zip \
    && unzip AriaNg.zip \
    && rm -f AriaNg.zip

COPY templates/ /etc/nginx/templates/
