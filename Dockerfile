
FROM node:20-alpine

# Set working directory
WORKDIR /usr/src/app

# Install dependencies (use package-lock.json if present)
COPY package*.json ./
RUN npm ci --only=production

# Copy application source
COPY . .

# Start the app (expects a "start" script in package.json)
RUN ["npm", "install"]
RUN ["npm", "rebuild"]
ENTRYPOINT ["npx", "."]
