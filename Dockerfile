FROM nginx:alpine
# Copy static site to Nginx default html directory
COPY site/ /usr/share/nginx/html/
