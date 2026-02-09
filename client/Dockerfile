FROM node:20

WORKDIR /app

RUN npm install -g pnpm

# Copy only package files
COPY package.json pnpm-lock.yaml ./

RUN pnpm install

# Install OpenSSL
RUN apt-get update && apt-get install -y openssl

# Copy entrypoint script
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

EXPOSE 5173

ENTRYPOINT ["/app/entrypoint.sh"]
