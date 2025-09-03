FROM python:3.9-slim

# Install dependencies
RUN apt-get update && \
    apt-get install -y wget unzip curl gnupg2 xvfb default-jre netcat-openbsd && \
    apt-get clean

# Install Chrome (using signed-by instead of apt-key)
RUN wget -q -O /usr/share/keyrings/google-linux-signing-key.gpg https://dl.google.com/linux/linux_signing_key.pub && \
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-linux-signing-key.gpg] http://dl.google.com/linux/chrome/deb/ stable main" \
    > /etc/apt/sources.list.d/google-chrome.list && \
    apt-get update && apt-get install -y google-chrome-stable && \
    rm -rf /var/lib/apt/lists/*

# Install ChromeDriver
RUN CHROME_VERSION=$(google-chrome --version | awk '{print $3}') && \
    DRIVER_VERSION=100.0.4896.20 && \
    wget -O /tmp/chromedriver.zip "https://chromedriver.storage.googleapis.com/${DRIVER_VERSION}/chromedriver_linux64.zip" && \
    unzip /tmp/chromedriver.zip -d /usr/local/bin/ && \
    rm /tmp/chromedriver.zip

# Install Python packages
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy your Selenium test script
COPY test_script.py /app/test_script.py
COPY wait-for-zalenium.sh /wait-for-zalenium.sh
RUN chmod +x /wait-for-zalenium.sh
WORKDIR /app


CMD ["/wait-for-zalenium.sh", "python", "test_script.py"]
