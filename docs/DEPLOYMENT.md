# 배포 가이드

주가예측모형 프로젝트 배포 가이드

## 로컬 개발 환경

### 1. 저장소 클론

```bash
git clone <repository-url>
cd workshop
```

### 2. 환경 변수 설정

```bash
# Backend
cp backend/.env.example backend/.env
# .env 파일을 열어 필요한 값 설정

# Frontend
cp frontend/.env.example frontend/.env
```

### 3. Docker Compose로 실행

```bash
docker-compose up -d
```

서비스 확인:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Docs: http://localhost:8000/api/docs

### 4. 개별 서비스 실행

#### Backend

```bash
cd backend
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload
```

#### Frontend

```bash
cd frontend
npm install
npm run dev
```

#### ML 모델 학습

```bash
cd ml
pip install -r requirements.txt
python training/train_model.py --data ../data/stock_data.csv --model lstm
```

## AWS 배포

### 아키텍처

```
┌─────────────────┐
│   Vercel        │  ← Frontend (Next.js)
│  (Frontend)     │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│   AWS ALB       │  ← Load Balancer
└────────┬────────┘
         │
    ┌────┴────┐
    ▼         ▼
┌────────┐ ┌────────┐
│ EC2 #1 │ │ EC2 #2 │  ← Backend (FastAPI)
└───┬────┘ └───┬────┘
    │          │
    └────┬─────┘
         ▼
┌─────────────────┐
│   AWS RDS       │  ← PostgreSQL + TimescaleDB
│ (PostgreSQL)    │
└─────────────────┘
         │
         ▼
┌─────────────────┐
│ ElastiCache     │  ← Redis
│   (Redis)       │
└─────────────────┘
```

### 1. Frontend 배포 (Vercel)

```bash
cd frontend
npm run build
vercel --prod
```

### 2. Backend 배포 (AWS EC2)

#### EC2 인스턴스 생성

1. AWS Console에서 EC2 인스턴스 생성
2. Ubuntu 22.04 LTS 선택
3. t3.medium 이상 권장
4. 보안 그룹 설정:
   - Port 22 (SSH)
   - Port 8000 (API)
   - Port 443 (HTTPS)

#### 배포 스크립트

```bash
# EC2 접속
ssh -i your-key.pem ubuntu@your-ec2-ip

# Docker 설치
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh
sudo usermod -aG docker ubuntu

# Docker Compose 설치
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# 코드 클론
git clone <repository-url>
cd workshop

# 환경 변수 설정
cp backend/.env.example backend/.env
# .env 파일 수정

# 실행
docker-compose up -d
```

### 3. 데이터베이스 (AWS RDS)

#### RDS PostgreSQL 생성

1. AWS Console에서 RDS 생성
2. PostgreSQL 15 선택
3. TimescaleDB 확장 수동 설치 또는 EC2에 직접 설치

```sql
-- RDS 접속 후
CREATE EXTENSION IF NOT EXISTS timescaledb;
```

#### 스키마 초기화

```bash
psql -h your-rds-endpoint -U postgres -d stock_prediction -f database/schemas/init.sql
psql -h your-rds-endpoint -U postgres -d stock_prediction -f database/schemas/seed_data.sql
```

### 4. Redis (AWS ElastiCache)

1. AWS Console에서 ElastiCache 생성
2. Redis 7.x 선택
3. 엔드포인트를 backend .env에 설정

### 5. ML 모델 (AWS Lambda 또는 EC2)

#### EC2 (GPU 인스턴스)

```bash
# p3.2xlarge 또는 g4dn.xlarge 권장
# CUDA 및 PyTorch 설치

# 모델 학습
cd ml
pip install -r requirements.txt
python training/train_model.py
```

#### Lambda (추론용)

```python
# Lambda 함수로 추론 엔진 배포
# API Gateway와 연동
```

## CI/CD 파이프라인

### GitHub Actions 설정

`.github/workflows/deploy.yml`:

```yaml
name: Deploy to Production

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Deploy to EC2
        env:
          PRIVATE_KEY: ${{ secrets.EC2_SSH_KEY }}
          HOST: ${{ secrets.EC2_HOST }}
        run: |
          echo "$PRIVATE_KEY" > private_key.pem
          chmod 600 private_key.pem
          ssh -i private_key.pem ubuntu@$HOST '
            cd /home/ubuntu/workshop &&
            git pull &&
            docker-compose down &&
            docker-compose up -d --build
          '
```

## 모니터링

### Sentry 설정

```python
# backend/main.py
import sentry_sdk

sentry_sdk.init(
    dsn=settings.SENTRY_DSN,
    traces_sample_rate=1.0,
)
```

### Grafana + Prometheus

```yaml
# docker-compose.yml에 추가
prometheus:
  image: prom/prometheus
  ports:
    - "9090:9090"

grafana:
  image: grafana/grafana
  ports:
    - "3001:3000"
```

## 보안

### SSL/TLS 인증서

```bash
# Let's Encrypt
sudo certbot --nginx -d your-domain.com
```

### 환경 변수 보안

- AWS Secrets Manager 사용
- 절대 .env 파일을 Git에 커밋하지 않기

### 방화벽 설정

```bash
# UFW 설정
sudo ufw allow 22
sudo ufw allow 80
sudo ufw allow 443
sudo ufw enable
```

## 백업

### 데이터베이스 백업

```bash
# 자동 백업 스크립트
pg_dump -h localhost -U postgres stock_prediction > backup_$(date +%Y%m%d).sql

# S3로 업로드
aws s3 cp backup_*.sql s3://your-backup-bucket/
```

## 스케일링

### 수평 확장

```bash
# EC2 Auto Scaling Group 설정
# Load Balancer 뒤에 여러 인스턴스 배치
```

### 수직 확장

```bash
# 인스턴스 타입 업그레이드
# t3.medium → t3.large → t3.xlarge
```
