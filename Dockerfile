FROM python:3.9-slim

# Set the working directory
WORKDIR /app

# Copy the requirements file
COPY src/backend/requirements.txt .

# Install the dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the backend source code
COPY src/backend ./src/backend

# Copy the frontend source code
COPY src/frontend ./src/frontend

# Expose the port the app runs on
EXPOSE 5000

# Command to run the application
CMD ["python", "src/backend/server.py"]