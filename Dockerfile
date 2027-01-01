FROM node:24-alpine

# Set working directory
WORKDIR /usr/src/app

# Install pnpm, at the version set in package.json
RUN corepack enable

# Install dependencies
COPY package.json pnpm-lock.yaml .npmrc ./
RUN pnpm install --frozen-lockfile

# Copy application source and compile it to dist/
COPY . .
RUN pnpm build

ENTRYPOINT ["node", "/usr/src/app/dist/index.js"]
