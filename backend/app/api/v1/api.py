"""
API v1 라우터 통합
"""
from fastapi import APIRouter

from app.api.v1.endpoints import prediction, analysis, portfolio

api_router = APIRouter()

# 각 엔드포인트 라우터 등록
api_router.include_router(prediction.router, prefix="/prediction", tags=["prediction"])
api_router.include_router(analysis.router, prefix="/analysis", tags=["analysis"])
api_router.include_router(portfolio.router, prefix="/portfolio", tags=["portfolio"])
