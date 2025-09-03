from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

grid_url = "http://zalenium:4444/wd/hub"  # Zalenium service name in docker-compose

options = Options()
options.add_argument("--no-sandbox")
options.add_argument("--disable-dev-shm-usage")
# options.add_argument("--headless=new") 

driver = webdriver.Remote(command_executor=grid_url, options=options)

driver.get("https://www.google.com")
print("Title:", driver.title)
time.sleep(100)
driver.quit()
