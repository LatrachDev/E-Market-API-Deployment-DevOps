# Use latest Node.js Alpine image
FROM node:25-alpine

# Set working directory
WORKDIR /app

# Copy package files first to leverage Docker cache
COPY package*.json ./

# Install production dependencies
RUN npm ci --omit=dev

# Copy rest of the source code
COPY . .

# Expose the app port (matches your .env)
EXPOSE 3000

# Start the application
CMD ["npm", "start"]
