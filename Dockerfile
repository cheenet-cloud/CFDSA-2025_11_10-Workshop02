# Stage 1: Build Angular application
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install Angular CLI and dependencies
RUN npm install -g @angular/cli && \
    npm install

# Copy application files needed for build
COPY angular.json tsconfig.json tsconfig.app.json tsconfig.spec.json ./
COPY src ./src
COPY public ./public

# Build the Angular application
RUN ng build

# Stage 2: Serve with Caddy
FROM caddy:2-alpine

# Set default port (can be overridden with CADDY_PORT env var)
ENV CADDY_PORT=3000

# Copy Caddy configuration
COPY caddy/Caddyfile /etc/caddy/Caddyfile

# Copy built Angular application
COPY --from=builder /app/dist/angular/browser /srv/html

# Copy error page
COPY caddy/error.html /srv/html/error.html

# Expose the port
EXPOSE 3000

# Change working directory to /srv for Caddy
WORKDIR /srv

# Run Caddy
CMD ["caddy", "run", "--config", "/etc/caddy/Caddyfile"]
