# Use official Python base image
FROM python:3.11-slim

ARG USER_NAME
ENV USER_NAME=$USER_NAME

# Set working directory in container
WORKDIR /app

# Copy requirements and Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy source code
COPY app.py .

EXPOSE 5001


# Run the application
CMD ["python", "app.py"]