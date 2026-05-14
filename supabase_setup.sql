-- =====================================================
-- Mission Alignment — AI 만달라트 캠페인
-- Supabase SQL Setup
-- =====================================================
-- 실행 방법:
--   Supabase Dashboard > SQL Editor 에 아래 내용 전체 붙여넣고 실행
-- =====================================================


-- 1. mandalarts 테이블
-- 9×9 그리드 데이터를 JSONB 로 저장합니다.
CREATE TABLE IF NOT EXISTS public.mandalarts (
  id          UUID          PRIMARY KEY DEFAULT gen_random_uuid(),
  user_name   TEXT          NOT NULL,
  dept_name   TEXT          NOT NULL DEFAULT '',
  round       SMALLINT      NOT NULL DEFAULT 1,
  goals       JSONB         NOT NULL DEFAULT '[]',   -- 9×9 string[][]
  created_at  TIMESTAMPTZ   NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ   NOT NULL DEFAULT NOW()
);

-- updated_at 자동 갱신 트리거
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_mandalarts_updated_at ON public.mandalarts;
CREATE TRIGGER trg_mandalarts_updated_at
  BEFORE UPDATE ON public.mandalarts
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


-- 2. comments 테이블
-- 특정 만달라트에 달린 응원/댓글을 저장합니다.
-- mandalart_id 가 NULL 이면 전체 타임라인 응원.
CREATE TABLE IF NOT EXISTS public.comments (
  id             UUID          PRIMARY KEY DEFAULT gen_random_uuid(),
  mandalart_id   UUID          REFERENCES public.mandalarts(id) ON DELETE CASCADE,
  sender_name    TEXT          NOT NULL DEFAULT '익명',
  content        TEXT          NOT NULL CHECK (char_length(content) BETWEEN 1 AND 100),
  created_at     TIMESTAMPTZ   NOT NULL DEFAULT NOW()
);


-- 3. Row Level Security (RLS)
ALTER TABLE public.mandalarts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.comments   ENABLE ROW LEVEL SECURITY;

-- 모든 사용자가 읽기 가능 (공개 캠페인)
CREATE POLICY "mandalarts_select_all" ON public.mandalarts
  FOR SELECT USING (true);

CREATE POLICY "comments_select_all" ON public.comments
  FOR SELECT USING (true);

-- 삽입은 익명 사용자도 허용 (anon key)
CREATE POLICY "mandalarts_insert_anon" ON public.mandalarts
  FOR INSERT WITH CHECK (true);

CREATE POLICY "comments_insert_anon" ON public.comments
  FOR INSERT WITH CHECK (true);


-- 4. Realtime Publication
-- Supabase Realtime 이 comments INSERT 이벤트를 감지하도록 설정
ALTER PUBLICATION supabase_realtime ADD TABLE public.comments;


-- 5. 인덱스
CREATE INDEX IF NOT EXISTS idx_mandalarts_round    ON public.mandalarts (round);
CREATE INDEX IF NOT EXISTS idx_mandalarts_dept     ON public.mandalarts (dept_name);
CREATE INDEX IF NOT EXISTS idx_comments_mandalart  ON public.comments   (mandalart_id);
CREATE INDEX IF NOT EXISTS idx_comments_created    ON public.comments   (created_at DESC);


-- 6. 샘플 데이터 (선택 사항 — 필요 없으면 삭제)
-- INSERT INTO public.mandalarts (user_name, dept_name, round, goals)
-- VALUES (
--   '홍길동', 'HR팀', 1,
--   '[
--     ["HR 역량 강화","팀 스터디","","매일 독서","","역량 교육","","",""],
--     ["","HR 트렌드","","","핵심목표1","","","핵심목표2",""],
--     ["","","","","","","","",""],
--     ["","","","","","","","",""],
--     ["매일 운동","","핵심목표8","","FUTURE INNOVATED","","핵심목표3","","건강관리"],
--     ["","","","","","","","",""],
--     ["","","","","","","","",""],
--     ["","핵심목표7","","","핵심목표4","","","핵심목표5",""],
--     ["","","","가족 소통","","재무 계획","","","봉사 활동"]
--   ]'
-- );
