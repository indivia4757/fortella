-- Supabase에서 실행해야 할 SQL 스키마
-- 1. Supabase 대시보드(https://app.supabase.com) 접속
-- 2. 프로젝트 선택
-- 3. SQL Editor로 이동
-- 4. 아래 SQL을 실행

-- fortella_customer_report 테이블 생성 (기존 테이블이 있다면 필요한 컬럼만 추가)
CREATE TABLE IF NOT EXISTS fortella_customer_report (
    id BIGSERIAL PRIMARY KEY,
    report_reason TEXT NOT NULL,
    report_content TEXT,
    app_version TEXT,
    platform TEXT DEFAULT 'flutter',
    status TEXT DEFAULT 'pending' CHECK (status IN ('pending', 'reviewed', 'resolved')),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 기존 테이블이 있는 경우 필요한 컬럼이 없다면 추가
-- ALTER TABLE fortella_customer_report ADD COLUMN IF NOT EXISTS report_reason TEXT;
-- ALTER TABLE fortella_customer_report ADD COLUMN IF NOT EXISTS app_version TEXT;
-- ALTER TABLE fortella_customer_report ADD COLUMN IF NOT EXISTS platform TEXT DEFAULT 'flutter';
-- ALTER TABLE fortella_customer_report ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'pending';

-- RLS (Row Level Security) 활성화
ALTER TABLE fortella_customer_report ENABLE ROW LEVEL SECURITY;

-- 기존 정책이 있다면 삭제
DROP POLICY IF EXISTS "Anyone can insert reports" ON fortella_customer_report;

-- 익명 사용자가 신고를 생성할 수 있도록 정책 설정 (더 명시적)
CREATE POLICY "Enable insert for anonymous users" ON fortella_customer_report
    FOR INSERT 
    TO anon 
    WITH CHECK (true);

-- 인증된 사용자도 신고할 수 있도록 추가 정책
CREATE POLICY "Enable insert for authenticated users" ON fortella_customer_report
    FOR INSERT 
    TO authenticated 
    WITH CHECK (true);

-- 관리자만 신고를 조회/수정할 수 있도록 정책 설정 (선택사항)
-- CREATE POLICY "Only admins can view reports" ON fortella_customer_report
--     FOR SELECT USING (auth.role() = 'admin');

-- 인덱스 생성 (성능 최적화)
CREATE INDEX IF NOT EXISTS idx_fortella_reports_created_at ON fortella_customer_report(created_at);
CREATE INDEX IF NOT EXISTS idx_fortella_reports_status ON fortella_customer_report(status);

-- updated_at 자동 업데이트 함수
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- updated_at 트리거 설정 (기존에 없다면 생성)
DROP TRIGGER IF EXISTS update_fortella_reports_updated_at ON fortella_customer_report;
CREATE TRIGGER update_fortella_reports_updated_at BEFORE UPDATE ON fortella_customer_report
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();