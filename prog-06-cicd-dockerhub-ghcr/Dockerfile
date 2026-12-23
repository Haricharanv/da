# Multi-Registry Automated Build Pipeline
FROM node:20-alpine

# OCI labels
LABEL org.opencontainers.image.source="https://github.com/Haricharanv/program-6"
LABEL org.opencontainers.image.description="Cloud-native automated build pipeline microservice"

# Set working directory
WORKDIR /app

# Copy dependency manifests
COPY package*.json ./

# Install production dependencies
RUN npm install --omit=dev

# Copy application source code
COPY . .

# Expose microservice port
EXPOSE 3000

# Default entrypoint
CMD ["npm", "start"]
