# 주가예측모형 (Stock Prediction Model)

> **팀 카산드라 (Team Cassandra)** - 예측 정확! 부의 증대!

## 📋 프로젝트 개요

다음 주 상승 종목을 선정하여 알려드리는 AI 기반 주가 예측 서비스입니다.

### 팀 정보
- **팀명**: 카산드라
- **의미**: 미래 예측을 정확하게 수행
- **슬로건**: 예측 정확! 부의 증대!

### 프로젝트 정보
- **서비스명**: 주가예측모형
- **한 줄 소개**: 다음 주 상승 종목을 선정하여 알려 드립니다
- **개발 기간**: 2025.12.30 ~

## 🎯 프로젝트 목표

### 비즈니스 목표
- 데이터 기반의 의사결정 지원을 통한 수익성 극대화 및 리스크 관리
- 알파(Alpha) 창출: 시장 평균 수익률을 상회하는 초과 수익 기회 발굴
- 운용 효율성 증대: 자동화된 스크리닝을 통한 분석 시간 단축

### 사용자 목표
- 명확한 투자 인사이트 확보 및 심리적 불확실성 해소
- 정교한 진입/청산 시점 파악
- 설명 가능한 AI (XAI)를 통한 의사결정 확신

### 기술 목표
- 멀티모달 데이터 통합 (주가, 거시경제 지표, 뉴스 감성 분석)
- 시계열 특수성 극복 (Transformer 기반 모델)
- 과적합 방지 (Walk-forward validation)

## ⚙️ 핵심 기능

### 1. XAI 기반 멀티모달 예측 엔진
- 거시 경제 지표, 기업 재무 데이터, 뉴스 감성 분석 통합
- SHAP/LIME 알고리즘을 활용한 예측 근거 시각화
- **우선순위**: High

### 2. 확률적 백테스팅 및 리스크 시뮬레이터 (VaR)
- 과거 패턴 기반 승률(Hit Rate) 산출
- 신뢰 구간 및 최대 손실액(VaR) 계산
- **우선순위**: High

### 3. LLM 기반 개인화 인사이트 서머리
- 페르소나별 맞춤형 분석 리포트
- 교육적 해설 또는 핵심 요약 제공
- **우선순위**: Medium

## 🛠 기술 스택

### Frontend
- Next.js (React)
- Tailwind CSS + Shadcn/ui
- TanStack Query + Zustand

### Backend
- FastAPI (Python)
- PostgreSQL + TimescaleDB
- Redis (Caching)

### AI/ML
- LSTM / PatchTST / Informer
- XGBoost / LightGBM
- SHAP (Explainability)
- OpenAI GPT-4o API

### Infrastructure
- AWS (EC2, Lambda)
- Vercel (Frontend)
- GitHub Actions
- Docker & Kubernetes

## 📁 프로젝트 구조

```
.
├── frontend/              # Next.js 프론트엔드
├── backend/              # FastAPI 백엔드
├── ml/                   # AI/ML 모델
│   ├── models/          # 학습된 모델
│   ├── training/        # 학습 스크립트
│   ├── inference/       # 추론 엔진
│   └── data_processing/ # 데이터 전처리
├── database/            # 데이터베이스
│   ├── schemas/        # 스키마 정의
│   └── migrations/     # 마이그레이션
├── infrastructure/      # 인프라 설정
│   ├── docker/         # Docker 파일
│   ├── k8s/           # Kubernetes 설정
│   └── ci-cd/         # CI/CD 파이프라인
└── docs/               # 프로젝트 문서
```

## 🚀 시작하기

### 필수 요구사항
- Python 3.11+
- Node.js 18+
- Docker & Docker Compose
- PostgreSQL 15+

### 설치 및 실행

1. **저장소 클론**
```bash
git clone <repository-url>
cd workshop
```

2. **Backend 설정**
```bash
cd backend
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload
```

3. **Frontend 설정**
```bash
cd frontend
npm install
npm run dev
```

4. **ML 모델 학습** (선택사항)
```bash
cd ml/training
python train_model.py
```

5. **Docker로 전체 스택 실행**
```bash
docker-compose up -d
```

## 👥 타겟 사용자

### 페르소나 1: 아테네 (경제학과 학생)
- **나이/직업**: 23세 / 경제학과 학생
- **니즈**: 이론과 실전의 연결, 리스크 관리 학습
- **사용 시나리오**: 전공 수업 연계, 투자 동아리 발표

### 페르소나 2: 코니 (변호사)
- **나이/직업**: 28세 / 미국 변호사
- **니즈**: 효율적인 투자 인사이트, 증거 기반 데이터
- **사용 시나리오**: 5분 브리핑, 빠른 의사결정

## 📊 개발 로드맵

### Phase 1: 기획 및 설계 ✅
- [x] 프로젝트 구조 설계
- [x] 기술 스택 선정
- [ ] UI/UX 디자인

### Phase 2: 핵심 기능 개발
- [ ] 데이터 수집 파이프라인
- [ ] ML 모델 학습 및 평가
- [ ] Backend API 개발
- [ ] Frontend 대시보드 개발

### Phase 3: 테스트 및 개선
- [ ] 단위 테스트 및 통합 테스트
- [ ] 성능 최적화
- [ ] 배포 및 모니터링

## 📝 라이선스

MIT License

## 👨‍💻 기여자

Team Cassandra

---

**주의**: 이 프로젝트는 교육 및 연구 목적으로 개발되었습니다. 실제 투자 결정에 사용하기 전에 반드시 전문가와 상담하세요.
