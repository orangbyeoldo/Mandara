# 🎯 Mission Alignment — AI 만달라트 캠페인

전사 임직원 미션·비전 교육용 웹앱.
**Next.js 14 + Supabase + OpenAI + Vercel** 로 구성됩니다.

---

## 🚀 빠른 배포 순서

### 1. Supabase 설정

1. [supabase.com](https://supabase.com) 에서 새 프로젝트 생성
2. **SQL Editor** 를 열고 `supabase_setup.sql` 전체 내용을 붙여넣고 실행
3. **Settings → API** 에서 아래 두 값을 복사

| 변수 | 위치 |
|------|------|
| `NEXT_PUBLIC_SUPABASE_URL` | Project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | anon public 키 |

### 2. OpenAI API 키 발급

[platform.openai.com](https://platform.openai.com) 에서 API 키 발급 후 복사.

### 3. Vercel 배포

```bash
# 로컬에서 먼저 확인
cp .env.local.example .env.local
# .env.local 에 위에서 복사한 값 채우기

npm install
npm run dev
```

Vercel 배포:

```bash
npx vercel --prod
```

또는 GitHub 에 Push 후 Vercel Dashboard 에서 **Import Project** → 환경 변수 세 개 입력 후 배포.

### 4. Vercel 환경 변수

Vercel Dashboard → Settings → Environment Variables:

```
NEXT_PUBLIC_SUPABASE_URL=https://xxx.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJ...
OPENAI_API_KEY=sk-proj-...
```

---

## 📁 프로젝트 구조

```
src/
├── app/
│   ├── layout.tsx            # 루트 레이아웃
│   ├── page.tsx              # 메인 만달라트 페이지
│   ├── globals.css           # 전역 스타일 (화이트 톤)
│   └── api/
│       ├── generate/route.ts # OpenAI → 8개 목표 생성
│       └── comments/route.ts # 응원 댓글 CRUD
├── components/
│   ├── MandalartGrid.tsx     # 9×9 그리드 (클릭 편집)
│   └── CheerStrip.tsx        # 실시간 응원 댄마쿠 효과
└── lib/
    └── supabase.ts           # Supabase 클라이언트
supabase_setup.sql            # DB 테이블 + RLS + Realtime
```

---

## ✨ 주요 기능

| 기능 | 설명 |
|------|------|
| AI 목표 생성 | GPT-4o-mini 로 핵심 미션 → 8개 CSF 자동 생성 |
| 셀 인라인 편집 | 9×9 모든 칸 클릭 시 바로 편집 |
| Supabase 저장 | 이름·부서·기수별 데이터 영구 저장 |
| 실시간 응원 | Supabase Realtime 댄마쿠 효과 |
| 이미지 저장 | html2canvas → 1920×1080 PNG (바탕화면용) |

---

## 🎨 디자인

- **화이트 톤** 베이스, 블루 포인트
- 중앙 핵심 목표: 파란색
- 1차 하위 목표: 연파랑
- 세부 실행 항목: 흰색 배경
