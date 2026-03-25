# Dockerfile
# Use Node.js 20
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package.json package-lock.json ./

# Install dependencies
RUN npm install

# Copy all project files
COPY . .

# Expose port for Next.js
EXPOSE 3000

# Run Next.js dev or build
CMD ["npm", "run", "dev"]