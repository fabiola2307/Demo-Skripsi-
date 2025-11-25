# 🚀 Deployment Guide

## Production Deployment Options

### Option 1: Docker Deployment (Recommended)

#### 1. Build Docker Images

```bash
# Build backend
cd apps/api
docker build -t sim-penilaian-api .

# Build frontend
cd apps/web
docker build -t sim-penilaian-web .
```

#### 2. Run with Docker Compose

```bash
# From project root
docker-compose -f docker-compose.prod.yml up -d
```

### Option 2: Cloud Deployment

#### Backend (FastAPI)

**Deploy to Railway/Render/Fly.io:**

1. Create new project
2. Connect GitHub repository
3. Set environment variables:
   ```
   DATABASE_URL=postgresql://...
   SECRET_KEY=your-production-secret
   ```
4. Deploy

**Deploy to AWS EC2:**

```bash
# SSH into EC2 instance
ssh -i your-key.pem ubuntu@your-ec2-ip

# Install dependencies
sudo apt update
sudo apt install python3-pip python3-venv postgresql

# Clone repository
git clone your-repo-url
cd apps/api

# Setup virtual environment
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# Setup systemd service
sudo nano /etc/systemd/system/sim-api.service
```

Service file content:
```ini
[Unit]
Description=SIM Penilaian API
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/home/ubuntu/apps/api
Environment="PATH=/home/ubuntu/apps/api/venv/bin"
ExecStart=/home/ubuntu/apps/api/venv/bin/uvicorn app.main:app --host 0.0.0.0 --port 8000

[Install]
WantedBy=multi-user.target
```

Enable and start:
```bash
sudo systemctl enable sim-api
sudo systemctl start sim-api
```

#### Frontend (React)

**Deploy to Vercel:**

```bash
cd apps/web
npm run build

# Install Vercel CLI
npm i -g vercel

# Deploy
vercel --prod
```

**Deploy to Netlify:**

```bash
cd apps/web
npm run build

# Install Netlify CLI
npm i -g netlify-cli

# Deploy
netlify deploy --prod --dir=dist
```

**Deploy to Nginx:**

```bash
# Build
npm run build

# Copy to nginx directory
sudo cp -r dist/* /var/www/html/

# Configure nginx
sudo nano /etc/nginx/sites-available/sim-penilaian
```

Nginx config:
```nginx
server {
    listen 80;
    server_name your-domain.com;
    
    root /var/www/html;
    index index.html;
    
    location / {
        try_files $uri $uri/ /index.html;
    }
    
    location /api {
        proxy_pass http://localhost:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### Database Setup (Production)

#### PostgreSQL on Cloud

**AWS RDS:**
1. Create RDS PostgreSQL instance
2. Configure security groups
3. Create database and user
4. Update DATABASE_URL

**DigitalOcean Managed Database:**
1. Create PostgreSQL cluster
2. Add trusted sources
3. Get connection string
4. Update DATABASE_URL

### Environment Variables

#### Backend (.env)
```
PROJECT_NAME="SIM Penilaian Siswa"
SECRET_KEY="your-very-secure-secret-key-change-this"
ALGORITHM="HS256"
ACCESS_TOKEN_EXPIRE_MINUTES=30
DATABASE_URL="postgresql://user:password@host:5432/dbname"
BACKEND_CORS_ORIGINS=["https://your-frontend-domain.com"]
```

#### Frontend (.env.production)
```
VITE_API_URL=https://your-api-domain.com/api/v1
```

### Security Checklist

- [ ] Change default SECRET_KEY
- [ ] Use strong database passwords
- [ ] Enable HTTPS (SSL/TLS)
- [ ] Configure CORS properly
- [ ] Set up firewall rules
- [ ] Enable database backups
- [ ] Use environment variables (never commit secrets)
- [ ] Implement rate limiting
- [ ] Set up monitoring and logging
- [ ] Regular security updates

### SSL/HTTPS Setup

#### Using Let's Encrypt (Certbot)

```bash
# Install certbot
sudo apt install certbot python3-certbot-nginx

# Generate certificate
sudo certbot --nginx -d your-domain.com

# Auto-renewal
sudo certbot renew --dry-run
```

### Monitoring

#### Backend Monitoring

```bash
# Install monitoring tools
pip install prometheus-fastapi-instrumentator

# Add to main.py
from prometheus_fastapi_instrumentator import Instrumentator

Instrumentator().instrument(app).expose(app)
```

#### Log Management

```bash
# Setup log rotation
sudo nano /etc/logrotate.d/sim-api
```

### Backup Strategy

#### Database Backup

```bash
# Automated daily backup
crontab -e

# Add:
0 2 * * * pg_dump sim_penilaian > /backups/sim_$(date +\%Y\%m\%d).sql
```

#### Application Backup

```bash
# Backup application files
tar -czf app-backup-$(date +%Y%m%d).tar.gz apps/
```

### Performance Optimization

#### Backend
- Use connection pooling
- Enable caching (Redis)
- Optimize database queries
- Use CDN for static assets

#### Frontend
- Enable code splitting
- Compress images
- Use lazy loading
- Enable service worker

### Troubleshooting

#### Backend Issues
```bash
# Check logs
sudo journalctl -u sim-api -f

# Check process
ps aux | grep uvicorn

# Test API
curl http://localhost:8000/health
```

#### Database Issues
```bash
# Check connections
psql -U user -d sim_penilaian -c "SELECT * FROM pg_stat_activity;"

# Check database size
psql -U user -d sim_penilaian -c "SELECT pg_size_pretty(pg_database_size('sim_penilaian'));"
```

### Scaling

#### Horizontal Scaling
- Use load balancer (Nginx, HAProxy)
- Deploy multiple API instances
- Use database read replicas

#### Vertical Scaling
- Increase server resources
- Optimize database configuration
- Use caching layer

---

For support: Contact development team


