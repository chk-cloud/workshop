-- 초기 데이터 (샘플)
-- Team Cassandra

-- 샘플 종목 데이터 삽입
INSERT INTO stocks (symbol, company_name, sector, industry, market, currency) VALUES
('AAPL', 'Apple Inc.', 'Technology', 'Consumer Electronics', 'NASDAQ', 'USD'),
('MSFT', 'Microsoft Corporation', 'Technology', 'Software', 'NASDAQ', 'USD'),
('GOOGL', 'Alphabet Inc.', 'Technology', 'Internet Services', 'NASDAQ', 'USD'),
('TSLA', 'Tesla Inc.', 'Automotive', 'Electric Vehicles', 'NASDAQ', 'USD'),
('NVDA', 'NVIDIA Corporation', 'Technology', 'Semiconductors', 'NASDAQ', 'USD'),
('JPM', 'JPMorgan Chase & Co.', 'Financial', 'Banking', 'NYSE', 'USD'),
('V', 'Visa Inc.', 'Financial', 'Payment Systems', 'NYSE', 'USD'),
('JNJ', 'Johnson & Johnson', 'Healthcare', 'Pharmaceuticals', 'NYSE', 'USD'),
('WMT', 'Walmart Inc.', 'Consumer', 'Retail', 'NYSE', 'USD'),
('PG', 'Procter & Gamble', 'Consumer', 'Consumer Goods', 'NYSE', 'USD')
ON CONFLICT (symbol) DO NOTHING;

-- 샘플 사용자 데이터 삽입
INSERT INTO users (email, username, hashed_password, full_name, persona_type) VALUES
('athena@example.com', 'athena_student', '$2b$12$placeholder_hash', 'Athena Lee', 'athena'),
('coni@example.com', 'coni_lawyer', '$2b$12$placeholder_hash', 'Coni Kim', 'coni')
ON CONFLICT (email) DO NOTHING;
