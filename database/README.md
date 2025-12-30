# 데이터베이스 스키마

주가예측모형의 데이터베이스 구조 및 마이그레이션 관리

## 구조

### 주요 테이블

#### 1. users
사용자 정보 및 페르소나 관리

#### 2. stocks
종목 정보 (심볼, 회사명, 섹터, 산업)

#### 3. stock_prices (TimescaleDB Hypertable)
시계열 주가 데이터 (OHLCV)

#### 4. predictions
AI 모델의 주가 예측 결과

#### 5. shap_analysis
설명 가능한 AI (XAI) 분석 결과

#### 6. portfolios
사용자 포트폴리오

#### 7. positions
보유 종목 정보

#### 8. transactions
매매 거래 내역

#### 9. news
뉴스 및 감성 분석 결과

#### 10. macro_indicators (TimescaleDB Hypertable)
거시 경제 지표

#### 11. backtest_results
백테스팅 결과

## 초기화

```bash
# PostgreSQL 데이터베이스 생성
createdb stock_prediction

# 스키마 초기화
psql -d stock_prediction -f schemas/init.sql

# 샘플 데이터 삽입
psql -d stock_prediction -f schemas/seed_data.sql
```

## TimescaleDB

시계열 데이터 최적화를 위해 TimescaleDB 확장을 사용합니다.

- `stock_prices`: 주가 데이터
- `macro_indicators`: 거시 경제 지표

## 마이그레이션

Alembic을 사용한 데이터베이스 마이그레이션:

```bash
cd backend
alembic revision --autogenerate -m "description"
alembic upgrade head
```
