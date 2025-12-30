"""
주가 예측 모델 학습 스크립트
Team Cassandra
"""
import argparse
import os
from datetime import datetime
import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
import joblib

# TODO: 실제 모델 임포트
# from models.lstm_model import LSTMPredictor
# from models.transformer_model import TransformerPredictor


def load_data(data_path: str) -> pd.DataFrame:
    """
    학습 데이터 로드

    Args:
        data_path: 데이터 파일 경로

    Returns:
        데이터프레임
    """
    print(f"Loading data from {data_path}...")
    # TODO: 실제 데이터 로드 구현
    return pd.DataFrame()


def preprocess_data(df: pd.DataFrame):
    """
    데이터 전처리

    Args:
        df: 원본 데이터프레임

    Returns:
        전처리된 특성과 레이블
    """
    print("Preprocessing data...")
    # TODO: 데이터 전처리 구현
    # - 결측치 처리
    # - 정규화/표준화
    # - 특성 엔지니어링
    # - 시계열 윈도우 생성
    return None, None


def train_model(X_train, y_train, model_type='lstm'):
    """
    모델 학습

    Args:
        X_train: 학습 특성
        y_train: 학습 레이블
        model_type: 모델 타입 ('lstm', 'transformer', 'xgboost')

    Returns:
        학습된 모델
    """
    print(f"Training {model_type} model...")

    if model_type == 'lstm':
        # TODO: LSTM 모델 학습
        pass
    elif model_type == 'transformer':
        # TODO: Transformer 모델 학습
        pass
    elif model_type == 'xgboost':
        # TODO: XGBoost 모델 학습
        pass

    return None


def evaluate_model(model, X_test, y_test):
    """
    모델 평가

    Args:
        model: 학습된 모델
        X_test: 테스트 특성
        y_test: 테스트 레이블

    Returns:
        평가 지표
    """
    print("Evaluating model...")
    # TODO: 모델 평가 구현
    # - MAE, RMSE, MAPE
    # - 방향성 정확도
    # - Sharpe Ratio

    metrics = {
        'mae': 0.0,
        'rmse': 0.0,
        'mape': 0.0,
        'direction_accuracy': 0.0,
    }

    return metrics


def save_model(model, model_path: str):
    """
    모델 저장

    Args:
        model: 학습된 모델
        model_path: 저장 경로
    """
    print(f"Saving model to {model_path}...")
    joblib.dump(model, model_path)
    print("Model saved successfully!")


def main():
    parser = argparse.ArgumentParser(description='주가 예측 모델 학습')
    parser.add_argument('--data', type=str, default='../data/stock_data.csv',
                        help='학습 데이터 경로')
    parser.add_argument('--model', type=str, default='lstm',
                        choices=['lstm', 'transformer', 'xgboost'],
                        help='모델 타입')
    parser.add_argument('--output', type=str, default='../models/',
                        help='모델 저장 경로')

    args = parser.parse_args()

    print("=" * 50)
    print("주가예측모형 - 모델 학습")
    print("Team Cassandra")
    print("=" * 50)

    # 1. 데이터 로드
    df = load_data(args.data)

    # 2. 전처리
    X, y = preprocess_data(df)

    # 3. 학습/테스트 분할
    # X_train, X_test, y_train, y_test = train_test_split(
    #     X, y, test_size=0.2, shuffle=False
    # )

    # 4. 모델 학습
    # model = train_model(X_train, y_train, model_type=args.model)

    # 5. 모델 평가
    # metrics = evaluate_model(model, X_test, y_test)
    # print("Evaluation Metrics:", metrics)

    # 6. 모델 저장
    # timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    # model_filename = f"{args.model}_model_{timestamp}.pkl"
    # model_path = os.path.join(args.output, model_filename)
    # save_model(model, model_path)

    print("\nTraining completed!")


if __name__ == "__main__":
    main()
