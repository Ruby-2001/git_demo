# 使用 Python 3.12 的官方映像作為基礎映像
FROM python:3.12-slim

# 設定工作目錄
WORKDIR /app

# 將當前目錄的內容複製到容器中的 /app 目錄
COPY . /app

# 安裝應用程式依賴
RUN pip install --no-cache-dir -r requirements.txt

# 暴露應用程式運行的連接埠
EXPOSE 5000

# 定義容器啟動時執行的命令
CMD ["python", "app.py"]