-- 주가예측모형 데이터베이스 스키마
-- Team Cassandra

-- TimescaleDB 확장 활성화 (시계열 데이터용)
CREATE EXTENSION IF NOT EXISTS timescaledb;

-- 사용자 테이블
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    username VARCHAR(100) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    persona_type VARCHAR(50) DEFAULT 'athena', -- 'athena' or 'coni'
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 종목 정보 테이블
CREATE TABLE IF NOT EXISTS stocks (
    id SERIAL PRIMARY KEY,
    symbol VARCHAR(20) UNIQUE NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    sector VARCHAR(100),
    industry VARCHAR(100),
    market VARCHAR(50), -- 'NASDAQ', 'NYSE', 'KOSPI', 'KOSDAQ' 등
    currency VARCHAR(10) DEFAULT 'USD',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 주가 데이터 테이블 (시계열)
CREATE TABLE IF NOT EXISTS stock_prices (
    time TIMESTAMP NOT NULL,
    stock_id INTEGER REFERENCES stocks(id),
    open NUMERIC(12, 4) NOT NULL,
    high NUMERIC(12, 4) NOT NULL,
    low NUMERIC(12, 4) NOT NULL,
    close NUMERIC(12, 4) NOT NULL,
    volume BIGINT NOT NULL,
    adjusted_close NUMERIC(12, 4),
    PRIMARY KEY (time, stock_id)
);

-- TimescaleDB hypertable로 변환
SELECT create_hypertable('stock_prices', 'time', if_not_exists => TRUE);

-- 예측 결과 테이블
CREATE TABLE IF NOT EXISTS predictions (
    id SERIAL PRIMARY KEY,
    stock_id INTEGER REFERENCES stocks(id),
    prediction_date DATE NOT NULL,
    target_date DATE NOT NULL,
    predicted_price NUMERIC(12, 4) NOT NULL,
    confidence_upper NUMERIC(12, 4),
    confidence_lower NUMERIC(12, 4),
    model_version VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- SHAP 분석 결과 테이블
CREATE TABLE IF NOT EXISTS shap_analysis (
    id SERIAL PRIMARY KEY,
    prediction_id INTEGER REFERENCES predictions(id),
    feature_name VARCHAR(100) NOT NULL,
    shap_value NUMERIC(12, 6) NOT NULL,
    feature_value NUMERIC(12, 6),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 포트폴리오 테이블
CREATE TABLE IF NOT EXISTS portfolios (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    name VARCHAR(255) NOT NULL,
    initial_cash NUMERIC(15, 2) DEFAULT 100000.00,
    current_cash NUMERIC(15, 2) DEFAULT 100000.00,
    total_value NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 포지션 테이블 (보유 종목)
CREATE TABLE IF NOT EXISTS positions (
    id SERIAL PRIMARY KEY,
    portfolio_id INTEGER REFERENCES portfolios(id),
    stock_id INTEGER REFERENCES stocks(id),
    quantity INTEGER NOT NULL,
    avg_price NUMERIC(12, 4) NOT NULL,
    current_price NUMERIC(12, 4),
    unrealized_pnl NUMERIC(12, 4),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(portfolio_id, stock_id)
);

-- 거래 내역 테이블
CREATE TABLE IF NOT EXISTS transactions (
    id SERIAL PRIMARY KEY,
    portfolio_id INTEGER REFERENCES portfolios(id),
    stock_id INTEGER REFERENCES stocks(id),
    transaction_type VARCHAR(10) NOT NULL, -- 'BUY' or 'SELL'
    quantity INTEGER NOT NULL,
    price NUMERIC(12, 4) NOT NULL,
    total_amount NUMERIC(15, 2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 뉴스 테이블
CREATE TABLE IF NOT EXISTS news (
    id SERIAL PRIMARY KEY,
    stock_id INTEGER REFERENCES stocks(id),
    title TEXT NOT NULL,
    content TEXT,
    source VARCHAR(255),
    url TEXT,
    published_at TIMESTAMP NOT NULL,
    sentiment_score NUMERIC(4, 3), -- -1.000 ~ 1.000
    sentiment_label VARCHAR(20), -- 'positive', 'negative', 'neutral'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 거시 경제 지표 테이블
CREATE TABLE IF NOT EXISTS macro_indicators (
    time TIMESTAMP NOT NULL,
    indicator_name VARCHAR(100) NOT NULL,
    value NUMERIC(15, 6) NOT NULL,
    unit VARCHAR(50),
    source VARCHAR(100),
    PRIMARY KEY (time, indicator_name)
);

-- TimescaleDB hypertable로 변환
SELECT create_hypertable('macro_indicators', 'time', if_not_exists => TRUE);

-- 백테스팅 결과 테이블
CREATE TABLE IF NOT EXISTS backtest_results (
    id SERIAL PRIMARY KEY,
    stock_id INTEGER REFERENCES stocks(id),
    model_version VARCHAR(50),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_return NUMERIC(10, 4),
    sharpe_ratio NUMERIC(10, 4),
    max_drawdown NUMERIC(10, 4),
    win_rate NUMERIC(5, 4),
    total_trades INTEGER,
    profitable_trades INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 인덱스 생성
CREATE INDEX idx_stock_prices_stock_id ON stock_prices(stock_id);
CREATE INDEX idx_predictions_stock_id ON predictions(stock_id);
CREATE INDEX idx_predictions_target_date ON predictions(target_date);
CREATE INDEX idx_portfolios_user_id ON portfolios(user_id);
CREATE INDEX idx_positions_portfolio_id ON positions(portfolio_id);
CREATE INDEX idx_transactions_portfolio_id ON transactions(portfolio_id);
CREATE INDEX idx_news_stock_id ON news(stock_id);
CREATE INDEX idx_news_published_at ON news(published_at);

-- 업데이트 타임스탬프 자동 갱신 함수
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- 트리거 생성
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_stocks_updated_at BEFORE UPDATE ON stocks
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_portfolios_updated_at BEFORE UPDATE ON portfolios
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_positions_updated_at BEFORE UPDATE ON positions
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
