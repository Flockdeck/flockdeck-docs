# The site is static files that cmd/docgen in the flockdeck repository wrote,
# so nothing is compiled. nginx serves the repository, less what .dockerignore
# keeps out.
#
# The base is pinned to nginx's minor version, so a rebuild takes its patch
# releases and never a new minor. Kept level with flockdeck-site's pin.
FROM nginx:1.31-alpine

COPY . /usr/share/nginx/html

# The server's configuration arrives with the site and is moved out of it, so
# it is not served as a page.
RUN mv /usr/share/nginx/html/nginx.conf /etc/nginx/conf.d/default.conf
