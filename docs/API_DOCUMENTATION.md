# API 문서

주가예측모형 REST API 문서

## Base URL

```
http://localhost:8000/api/v1
```

## 인증

JWT Bearer Token 방식 (추후 구현)

```
Authorization: Bearer <token>
```

## 엔드포인트

### 1. 주가 예측 (Prediction)

#### GET /prediction/

전체 예측 목록 조회

**Response**
```json
{
  "message": "주가 예측 목록",
  "predictions": [],
  "timestamp": "2025-12-30T12:00:00"
}
```

#### GET /prediction/stock/{symbol}

특정 종목 주가 예측

**Parameters**
- `symbol` (path): 종목 심볼 (예: AAPL, TSLA)
- `days` (query, optional): 예측 기간 (일), 기본값: 7

**Response**
```json
{
  "symbol": "AAPL",
  "prediction_days": 7,
  "current_price": 150.25,
  "predicted_prices": [151.0, 152.5, 153.2, ...],
  "confidence_interval": {
    "upper": [155.0, 156.5, ...],
    "lower": [147.0, 148.5, ...]
  },
  "shap_values": {},
  "risk_metrics": {
    "var_95": -5.2,
    "expected_return": 2.5,
    "volatility": 1.8
  },
  "timestamp": "2025-12-30T12:00:00"
}
```

#### GET /prediction/top-picks

이번 주 상승 예상 종목 추천

**Parameters**
- `count` (query, optional): 추천 종목 수, 기본값: 5
- `sector` (query, optional): 업종 필터

**Response**
```json
{
  "top_picks": [
    {
      "symbol": "AAPL",
      "company_name": "Apple Inc.",
      "sector": "Technology",
      "predicted_return": 5.2,
      "confidence": 0.85
    }
  ],
  "sector": null,
  "analysis_date": "2025-12-30T12:00:00",
  "recommendation": "서로 다른 업종 2개 종목 선정"
}
```

#### POST /prediction/batch

여러 종목 일괄 예측

**Request Body**
```json
{
  "symbols": ["AAPL", "MSFT", "GOOGL"]
}
```

**Response**
```json
{
  "results": [],
  "processed_count": 3,
  "timestamp": "2025-12-30T12:00:00"
}
```

### 2. 분석 (Analysis)

#### GET /analysis/shap/{symbol}

SHAP 기반 설명 가능한 AI 분석

**Response**
```json
{
  "symbol": "AAPL",
  "shap_values": {
    "interest_rate": -0.5,
    "exchange_rate": 0.2,
    "news_sentiment": 0.8,
    "technical_indicators": 0.3,
    "volume": 0.1
  },
  "feature_importance": [
    {"feature": "news_sentiment", "importance": 0.8},
    {"feature": "interest_rate", "importance": 0.5}
  ],
  "explanation": "금리 인상 영향으로 주가 상승 예측",
  "timestamp": "2025-12-30T12:00:00"
}
```

#### GET /analysis/risk/{symbol}

리스크 분석 (VaR, 백테스팅)

**Response**
```json
{
  "symbol": "AAPL",
  "var_95": -5.2,
  "var_99": -8.5,
  "expected_return": 2.5,
  "volatility": 1.8,
  "sharpe_ratio": 1.39,
  "max_drawdown": -12.5,
  "backtesting": {
    "win_rate": 0.65,
    "average_profit": 3.2,
    "total_trades": 100
  },
  "timestamp": "2025-12-30T12:00:00"
}
```

#### GET /analysis/sentiment/{symbol}

뉴스 감성 분석

**Parameters**
- `days` (query, optional): 분석 기간 (일), 기본값: 7

**Response**
```json
{
  "symbol": "AAPL",
  "sentiment_score": 0.65,
  "sentiment_label": "positive",
  "news_count": 25,
  "key_topics": ["iPhone", "AI", "earnings"],
  "sentiment_trend": [0.5, 0.6, 0.65],
  "timestamp": "2025-12-30T12:00:00"
}
```

#### GET /analysis/llm-summary/{symbol}

LLM 기반 개인화 인사이트 서머리

**Parameters**
- `persona` (query, optional): 페르소나 타입 (athena/coni), 기본값: athena

**Response (Athena)**
```json
{
  "symbol": "AAPL",
  "persona": "athena",
  "report": {
    "type": "educational",
    "summary": "학습 리포트: 경제 이론과 실제 주가 변동의 상관관계",
    "key_insights": [],
    "related_theory": "효율적 시장 가설",
    "learning_points": []
  },
  "timestamp": "2025-12-30T12:00:00"
}
```

**Response (Coni)**
```json
{
  "symbol": "AAPL",
  "persona": "coni",
  "report": {
    "type": "brief",
    "summary": "3줄 요약: 매수 추천, 예상 수익률 5%, 최대 손실 -2%",
    "action": "buy",
    "expected_return": 0.05,
    "max_loss": -0.02
  },
  "timestamp": "2025-12-30T12:00:00"
}
```

### 3. 포트폴리오 (Portfolio)

#### GET /portfolio/

사용자 포트폴리오 조회

**Response**
```json
{
  "total_value": 105000.00,
  "cash": 50000.00,
  "positions": [],
  "daily_return": 1.5,
  "total_return": 5.0,
  "timestamp": "2025-12-30T12:00:00"
}
```

#### POST /portfolio/

새 포트폴리오 생성

**Request Body**
```json
{
  "name": "My Portfolio",
  "initial_cash": 100000.00
}
```

#### POST /portfolio/positions

포지션 추가 (매수)

**Request Body**
```json
{
  "symbol": "AAPL",
  "quantity": 10,
  "price": 150.25
}
```

#### DELETE /portfolio/positions/{symbol}

포지션 제거 (매도)

**Parameters**
- `quantity` (query): 매도 수량

#### GET /portfolio/performance

포트폴리오 성과 분석

**Response**
```json
{
  "total_return": 5.0,
  "annualized_return": 15.5,
  "volatility": 12.3,
  "sharpe_ratio": 1.26,
  "max_drawdown": -8.5,
  "win_rate": 0.65,
  "best_trade": {},
  "worst_trade": {},
  "timestamp": "2025-12-30T12:00:00"
}
```

## 에러 응답

모든 에러는 다음 형식으로 반환됩니다:

```json
{
  "detail": "에러 메시지"
}
```

### HTTP 상태 코드

- `200`: 성공
- `400`: 잘못된 요청
- `401`: 인증 실패
- `403`: 권한 없음
- `404`: 리소스 없음
- `500`: 서버 에러
