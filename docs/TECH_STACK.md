# 기술 스택

주가예측모형 프로젝트에서 사용하는 기술 스택

## Frontend

### Core
- **Next.js 14**: React 기반 프레임워크
- **React 18**: UI 라이브러리
- **TypeScript**: 타입 안정성

### Styling
- **Tailwind CSS**: 유틸리티 기반 CSS 프레임워크
- **Shadcn/ui**: 재사용 가능한 컴포넌트 라이브러리

### State Management
- **TanStack Query (React Query)**: 서버 상태 관리
- **Zustand**: 클라이언트 상태 관리

### Data Visualization
- **Recharts**: 차트 라이브러리
- **Lucide React**: 아이콘 라이브러리

## Backend

### Core
- **FastAPI**: Python 기반 웹 프레임워크
- **Uvicorn**: ASGI 서버
- **Pydantic**: 데이터 검증

### Database
- **PostgreSQL**: 관계형 데이터베이스
- **TimescaleDB**: 시계열 데이터베이스 확장
- **SQLAlchemy**: ORM
- **Alembic**: 데이터베이스 마이그레이션

### Caching
- **Redis**: 인메모리 데이터 스토어

### Authentication
- **python-jose**: JWT 토큰
- **passlib**: 비밀번호 해싱
- **NextAuth.js**: 프론트엔드 인증

## AI/ML

### Deep Learning
- **PyTorch**: 딥러닝 프레임워크
- **Transformers**: Hugging Face 트랜스포머

### Traditional ML
- **XGBoost**: Gradient Boosting
- **LightGBM**: Gradient Boosting
- **Scikit-learn**: 머신러닝 라이브러리

### Time Series
- **Prophet**: 시계열 예측
- **Statsmodels**: 통계 모델링

### Explainability
- **SHAP**: SHapley Additive exPlanations
- **LIME**: Local Interpretable Model-agnostic Explanations

### Data Processing
- **Pandas**: 데이터 분석
- **NumPy**: 수치 계산
- **TA-Lib**: 기술적 지표

### NLP & Sentiment
- **NLTK**: 자연어 처리
- **TextBlob**: 감성 분석
- **VADER Sentiment**: 감성 분석

### LLM
- **OpenAI GPT-4o**: 대규모 언어 모델
- **LangChain**: LLM 애플리케이션 프레임워크

## Data Collection

- **yfinance**: Yahoo Finance API
- **Alpha Vantage**: 주식 및 경제 데이터 API
- **Beautiful Soup**: 웹 스크래핑

## Infrastructure

### Containerization
- **Docker**: 컨테이너화
- **Docker Compose**: 멀티 컨테이너 오케스트레이션

### Cloud
- **AWS**:
  - EC2: 컴퓨팅
  - Lambda: 서버리스
  - S3: 스토리지
  - RDS: 관리형 데이터베이스
- **Vercel**: 프론트엔드 호스팅

### CI/CD
- **GitHub Actions**: 지속적 통합/배포

### Monitoring & Logging
- **Sentry**: 에러 추적
- **Grafana**: 메트릭 시각화
- **Prometheus**: 메트릭 수집

## Development Tools

### Version Control
- **Git**: 버전 관리
- **GitHub**: 코드 호스팅

### Code Quality
- **Black**: Python 코드 포매터
- **Flake8**: Python 린터
- **mypy**: Python 타입 체커
- **ESLint**: JavaScript/TypeScript 린터
- **Prettier**: 코드 포매터

### Testing
- **pytest**: Python 테스트 프레임워크
- **pytest-asyncio**: 비동기 테스트
- **pytest-cov**: 코드 커버리지
- **Jest**: JavaScript 테스트 프레임워크

### ML Ops
- **MLflow**: ML 실험 추적
- **Optuna**: 하이퍼파라미터 최적화
- **TensorBoard**: 학습 시각화

## 아키텍처 패턴

### Backend
- **RESTful API**: API 설계
- **Dependency Injection**: FastAPI DI
- **Repository Pattern**: 데이터 접근 계층

### Frontend
- **Server Components**: Next.js 14
- **Client Components**: 상호작용 컴포넌트
- **API Routes**: 서버사이드 라우트

### ML Pipeline
- **ETL Pipeline**: 데이터 수집 및 전처리
- **Model Training Pipeline**: 모델 학습
- **Inference Pipeline**: 실시간 예측
