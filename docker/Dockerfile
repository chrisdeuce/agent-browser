FROM node:20-slim

# Install system deps for Chromium
RUN apt-get update && apt-get install -y \
    chromium \
    chromium-driver \
    ca-certificates \
    fonts-liberation \
    libnss3 \
    libatk-bridge2.0-0 \
    libgtk-3-0 \
    libxss1 \
    libasound2 \
    xdg-utils \
    bash \
    && rm -rf /var/lib/apt/lists/*

# Set Chromium path
ENV CHROME_PATH=/usr/bin/chromium
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true

# Install agent-browser
RUN npm install -g agent-browser

# Install the browser binary used by agent-browser
RUN agent-browser install

WORKDIR /app

COPY . .

RUN chmod +x run-tests.sh tests/*.sh helpers/*.sh

ENTRYPOINT ["./run-tests.sh"]
