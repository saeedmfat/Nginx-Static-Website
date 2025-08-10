# Stage 1: Build environment
FROM nginx:stable-alpine as builder

# Copy nginx configuration
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf

# Stage 2: Production image
FROM nginx:stable-alpine

# Install gettext for envsubst (for environment variable substitution)
RUN apk add --no-cache gettext

# Copy nginx configuration from builder
COPY --from=builder /etc/nginx/nginx.conf /etc/nginx/nginx.conf
COPY --from=builder /etc/nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf

# Copy static website content
COPY static/ /usr/share/nginx/html/

# Set permissions (nginx user is created by the base image)
RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chmod -R 755 /usr/share/nginx/html

# Health check
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget --no-verbose --tries=1 --spider http://localhost:80 || exit 1

# Expose port 80 (HTTP)
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
