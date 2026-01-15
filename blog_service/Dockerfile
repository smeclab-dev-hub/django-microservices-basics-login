# Blog Service Dockerfile
FROM python:3.11-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set work directory
WORKDIR /app

# Install dependencies
RUN pip install --upgrade pip
RUN pip install django djangorestframework djangorestframework-simplejwt PyJWT cryptography gunicorn

# Copy project files
COPY . .

# Expose port
EXPOSE 8001

# Run the application with gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8001", "blog_service.wsgi:application"]
