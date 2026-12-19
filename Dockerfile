
# Use a lightweight Python base image
FROM python:3.12-slim

# Configure Python environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Set the working directory
WORKDIR /app

# Copy the dependency file
COPY requirements.txt .

# Install dependencies without pip caching
RUN pip install --no-cache-dir -r requirements.txt

# Create a non-root user
RUN groupadd --system appgroup && \
    useradd --system --gid appgroup appuser

# Copy the application code
COPY app.py .

# Switch to the non-root user
USER appuser

# Document the application port
EXPOSE 5000

# Start the Flask application
CMD ["python", "app.py"]
