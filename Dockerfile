FROM nginx:1.31.11-alpine
COPY nginx.conf /etc/nginx/nginx.conf
COPY index.html resume_en.pdf resume_de.pdf /usr/share/nginx/html/
