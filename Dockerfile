# 1. Base Image: We don't start from scratch. We start with a lightweight Linux OS that already has Python installed.
FROM python:3.10-slim

# 2. Working Directory: Create a folder inside the container called /app and make it our current directory.
WORKDIR /app

# 3. Cache Optimization: Copy ONLY the requirements file first. 
# Docker caches steps. If you change your code but not your dependencies, Docker skips reinstalling them.
COPY requirements.txt .

# 4. Install Dependencies: Run pip inside the container. 
# (--no-cache-dir keeps the container size small by not saving the downloaded installation packages)
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the Code: Now copy the rest of your files (like main.py) into the /app folder inside the container.
COPY . .

# 6. Expose Port: Tell Docker that this container will communicate on port 8000.
EXPOSE 8000

# 7. The Execution Command: The command that runs when the container actually starts.
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]