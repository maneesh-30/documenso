-- AlterTable
-- Existing rows are backfilled to 'SES'. The DEFAULT is kept permanently so that
-- older application versions, which never write signatureLevel, can still insert.
ALTER TABLE "Envelope" ADD COLUMN "signatureLevel" TEXT NOT NULL DEFAULT 'SES';
