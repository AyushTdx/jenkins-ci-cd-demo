# Use Python image
FROM python:3.10-slim

# Create app directory
WORKDIR /app

# Install dependencies first (cache layer)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy code
COPY . .

# Expose port
EXPOSE 5000

# Start API
CMD ["python", "app.py"]
