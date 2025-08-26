#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: ./deploy.sh YOUR_DROPLET_IP"
    echo "Example: ./deploy.sh 143.198.123.45"
    exit 1
fi

DROPLET_IP=$1

echo "🚀 Deploying Flask app to $DROPLET_IP..."

echo "📦 Copying files to droplet..."
scp -r . root@$DROPLET_IP:/root/flask-app

echo "🐳 Starting deployment on droplet..."
ssh root@$DROPLET_IP << 'EOF'
cd /root/flask-app
docker-compose down 2>/dev/null || true
docker-compose up -d
docker-compose ps
EOF

echo "✅ Deployment complete!"
echo "🌐 Your app should be available at: http://$DROPLET_IP"
echo "🔍 Health check: http://$DROPLET_IP/api/health"