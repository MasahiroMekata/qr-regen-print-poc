-- 物流管理支援システム D1 追加マイグレーション (v7.0)
-- 適用: npx wrangler d1 execute qr-regen-print-db --remote --file=0002_rev_and_purge.sql
--   または Cloudflareダッシュボードの D1 Console に貼り付けて実行
--
-- rev: レコードごとの版数。版数が大きいものだけが上書きできる (競合ガード)。
-- 既存レコードは 0 から始まり、端末が次に保存したとき (rev=1以上) に置き換わる。
ALTER TABLE qr_records ADD COLUMN rev INTEGER NOT NULL DEFAULT 0;
CREATE INDEX IF NOT EXISTS idx_qr_records_updated ON qr_records (updated_at);
CREATE INDEX IF NOT EXISTS idx_qr_records_deleted ON qr_records (deleted_at);
