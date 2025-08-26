# Simple Flask Web App

A dockerized Flask web application ready for deployment on DigitalOcean droplets.

## Features

- Simple Flask web server with HTML frontend
- Health check and info API endpoints
- Production-ready with Gunicorn
- Fully dockerized for easy deployment

## Local Development

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Run the app:
```bash
python app.py
```

Visit `http://localhost:5000` to see the app.

## Docker Deployment

### Build and run locally:
```bash
docker build -t flask-app .
docker run -p 80:5000 flask-app
```

### Or use docker-compose:
```bash
docker-compose up -d
```

## DigitalOcean Droplet Deployment

### 1. Create a new droplet with Docker pre-installed

### 2. Copy files to your droplet:
```bash
scp -r . root@your-droplet-ip:/root/flask-app
```

### 3. SSH into your droplet:
```bash
ssh root@your-droplet-ip
```

### 4. Navigate to the app directory and deploy:
```bash
cd /root/flask-app
docker-compose up -d
```

### 5. Your app will be available at:
```
http://your-droplet-ip
```

## API Endpoints

- `GET /` - Main web interface
- `GET /api/health` - Health check endpoint
- `GET /api/info` - Application information

## Environment Variables

- `PORT` - Port to run the app (default: 5000)
- `FLASK_ENV` - Flask environment (development/production)
- `ENVIRONMENT` - Application environment for info endpoint