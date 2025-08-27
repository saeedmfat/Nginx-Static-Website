This Dockerfile is a multi-stage build for setting up an Nginx web server to serve static content. Let me break it down in detail:

## **Stage 1: Builder Stage**
```dockerfile
FROM nginx:stable-alpine as builder
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf
```
- **Purpose**: Creates a temporary build environment
- **Base Image**: Uses the lightweight `nginx:stable-alpine` (Alpine Linux-based)
- **Action**: Copies Nginx configuration files into the temporary image
- **Why multi-stage?**: Keeps the final production image clean without unnecessary build artifacts

## **Stage 2: Production Image**
```dockerfile
FROM nginx:stable-alpine
```
- Starts fresh with the same base image for the final production container

## **Dependencies Installation**
```dockerfile
RUN apk add --no-cache gettext
```
- Installs `gettext` package which provides `envsubst` command
- `--no-cache`: Doesn't store package index, keeping image smaller
- **Purpose**: Allows environment variable substitution in configuration files

## **Configuration Copy**
```dockerfile
COPY --from=builder /etc/nginx/nginx.conf /etc/nginx/nginx.conf
COPY --from=builder /etc/nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf
```
- Copies the pre-configured Nginx files from the builder stage
- **Benefit**: Configuration is prepared in builder stage, final image stays clean

## **Content Deployment**
```dockerfile
COPY static/ /usr/share/nginx/html/
```
- Copies static website files (HTML, CSS, JS, images) to Nginx's default web root

## **Permissions Setup**
```dockerfile
RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chmod -R 755 /usr/share/nginx/html
```
- Changes ownership to `nginx` user (created by base image)
- Sets appropriate permissions (read/execute for all, read/write/execute for owner)
- **Security**: Ensures Nginx can properly serve the files

## **Health Check**
```dockerfile
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget --no-verbose --tries=1 --spider http://localhost:80 || exit 1
```
- **Interval**: Checks every 30 seconds
- **Timeout**: Fails if check takes longer than 3 seconds
- **Command**: Uses `wget` to test if Nginx is responding on port 80
- **Purpose**: Docker can automatically detect and restart unhealthy containers

## **Port Exposition**
```dockerfile
EXPOSE 80
```
- Documents that the container listens on port 80 (HTTP)
- Doesn't actually publish the port - that's done at runtime with `-p` flag

## **Startup Command**
```dockerfile
CMD ["nginx", "-g", "daemon off;"]
```
- Starts Nginx in foreground mode (`daemon off`)
- **Why foreground?**: Docker expects containers to run in foreground, not as daemons

## **Key Benefits:**
1. **Small Image Size**: Uses Alpine Linux and multi-stage build
2. **Security**: Proper user permissions and minimal packages
3. **Reliability**: Health checks ensure service availability
4. **Configurability**: Ready for environment variable substitution
5. **Production Ready**: Includes all best practices for web serving

## **Typical Usage:**
```bash
docker build -t my-website .
docker run -d -p 80:80 --name webserver my-website
```

This Dockerfile creates an optimized, production-ready Nginx server for static websites.