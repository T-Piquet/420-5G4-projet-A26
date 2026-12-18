FROM nginx:alpine

# Bundle autonome du REPL Strudel, épinglé sur une version précise.
RUN wget -q -O /usr/share/nginx/html/strudel-repl.js \
      https://unpkg.com/@strudel/repl@1.4.0/dist/index.js

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
