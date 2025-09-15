FROM ghcr.io/puppeteer/puppeteer:20.0.0

WORKDIR /app

# Copy package files and install
COPY package*.json ./
RUN npm install

# Copy rest of the app
COPY . .

EXPOSE 3177

CMD ["node", "pdf-fetcher.js"]
