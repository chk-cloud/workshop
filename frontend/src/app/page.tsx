'use client'

import Link from 'next/link'
import { TrendingUp, Brain, Shield } from 'lucide-react'

export default function Home() {
  return (
    <main className="min-h-screen bg-gradient-to-br from-navy-900 via-navy-700 to-navy-500">
      {/* Hero Section */}
      <div className="container mx-auto px-4 py-20">
        <div className="text-center">
          <h1 className="text-5xl font-bold text-white mb-4">
            주가예측모형
          </h1>
          <p className="text-xl text-emerald-400 mb-2">
            Team Cassandra
          </p>
          <p className="text-2xl text-white mb-8">
            예측 정확! 부의 증대!
          </p>
          <p className="text-lg text-gray-300 mb-12 max-w-2xl mx-auto">
            이론을 실전으로, 시간을 수익으로. <br />
            AI가 설명하는 정교한 주가 예측 서비스
          </p>

          {/* CTA Buttons */}
          <div className="flex gap-4 justify-center mb-16">
            <Link
              href="/dashboard"
              className="px-8 py-3 bg-emerald-500 text-white rounded-lg font-semibold hover:bg-emerald-600 transition"
            >
              지금 무료로 시작하기
            </Link>
            <Link
              href="/demo"
              className="px-8 py-3 border-2 border-emerald-500 text-emerald-500 rounded-lg font-semibold hover:bg-emerald-500 hover:text-white transition"
            >
              데모 리포트 보기
            </Link>
          </div>
        </div>

        {/* Features */}
        <div className="grid md:grid-cols-3 gap-8 mt-20">
          <FeatureCard
            icon={<Brain className="w-12 h-12 text-emerald-400" />}
            title="XAI 기반 예측"
            description="설명 가능한 AI로 예측 근거를 명확하게 제시합니다"
          />
          <FeatureCard
            icon={<TrendingUp className="w-12 h-12 text-emerald-400" />}
            title="리스크 시뮬레이터"
            description="VaR 분석과 백테스팅으로 리스크를 정량화합니다"
          />
          <FeatureCard
            icon={<Shield className="w-12 h-12 text-emerald-400" />}
            title="개인화 인사이트"
            description="LLM 기반 맞춤형 투자 리포트를 제공합니다"
          />
        </div>
      </div>
    </main>
  )
}

function FeatureCard({
  icon,
  title,
  description,
}: {
  icon: React.ReactNode
  title: string
  description: string
}) {
  return (
    <div className="bg-white/10 backdrop-blur-lg rounded-xl p-6 text-center hover:bg-white/20 transition">
      <div className="flex justify-center mb-4">{icon}</div>
      <h3 className="text-xl font-semibold text-white mb-2">{title}</h3>
      <p className="text-gray-300">{description}</p>
    </div>
  )
}
