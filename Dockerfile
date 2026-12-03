# Start from the official lightweight Nginx web server image
FROM nginx:alpine

# Install curl so Docker can run health checks
RUN apk add --no-cache curl

# Copy your custom HTML file into Nginx's web root folder
COPY index.html /usr/share/nginx/html/index.html

# Document that the container listens on port 80
EXPOSE 80

# Configure automatic health monitoring every 30 seconds
HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD curl -f http://localhost/ || exit 1