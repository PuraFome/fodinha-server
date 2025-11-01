FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Install dependencies (only production)
COPY package*.json ./
RUN npm install --production

# Copy source
COPY . .

ENV NODE_ENV=production

# The server listens on 8080
EXPOSE 8080

CMD ["npm", "start"]
