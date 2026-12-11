-- ============================================================
-- 試合の種別（大会 / プチスパー）
--
-- 適用方法: Supabase ダッシュボード → SQL Editor にそのまま貼って実行
--
-- 未適用のままでも画面は動く（種別欄は保存されず「大会」として
-- 扱われる）。適用後は新規登録・編集の両方で種別を保存できる。
-- ============================================================

ALTER TABLE public.matches
  ADD COLUMN IF NOT EXISTS category text NOT NULL DEFAULT '大会';

-- 既存の試合はすべて「大会」として扱う
UPDATE public.matches
   SET category = '大会'
 WHERE category IS NULL OR category = '';

-- 想定外の値が入らないようにする
ALTER TABLE public.matches
  DROP CONSTRAINT IF EXISTS matches_category_check;
ALTER TABLE public.matches
  ADD CONSTRAINT matches_category_check CHECK (category IN ('大会', 'プチスパー'));

-- PostgREST にスキーマを読み直させる
NOTIFY pgrst, 'reload schema';
