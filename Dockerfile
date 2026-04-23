# Build stage
# FROM node:22-alpine AS builder

# WORKDIR /app

# COPY package*.json ./
# RUN npm ci

# COPY tsconfig.json ./
# COPY src ./src
# COPY prisma ./prisma

# RUN npm run build

# # Production stage
# FROM node:22-alpine AS runner

# WORKDIR /app

# COPY package*.json ./
# RUN npm ci --omit=dev

# COPY --from=builder /app/dist ./dist
# COPY prisma ./prisma

# RUN npx prisma generate

# EXPOSE 3000

# CMD ["node", "dist/server.js"]
FROM node:20-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run build

EXPOSE 3000

CMD ["node","dist/index.js"]
