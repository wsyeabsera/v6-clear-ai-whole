# Use Node.js LTS version (matches your engines requirement >=18.0.0)
FROM node:20-slim

# Set working directory
WORKDIR /workspace

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy entire project (Cursor will mount the actual files, this is for initial setup)
# The actual code will be mounted as a volume by Cursor
COPY . .

# Install backend dependencies (this handles the workspace setup)
WORKDIR /workspace/backend
RUN npm install

# Install frontend dependencies
WORKDIR /workspace/ai-frontend
RUN npm install

# Set working directory back to root
WORKDIR /workspace

# Default command
CMD ["/bin/bash"]

