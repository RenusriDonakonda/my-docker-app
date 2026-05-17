# Use lightweight web server
FROM nginx:alpine

# Copy our HTML file to nginx serve directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80 (inside container)
EXPOSE 80