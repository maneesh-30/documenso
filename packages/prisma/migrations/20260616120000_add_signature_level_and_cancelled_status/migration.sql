-- AlterTable
-- The DEFAULT is intentionally kept permanently: the previous release creates
-- envelopes without signatureLevel and relies on it to fill the column.
-- Existing rows are backfilled to 'SES' by the NOT NULL DEFAULT.
ALTER TABLE "Envelope" ADD COLUMN IF NOT EXISTS "signatureLevel" TEXT NOT NULL DEFAULT 'SES';

-- AlterEnum
ALTER TYPE "DocumentStatus" ADD VALUE IF NOT EXISTS 'CANCELLED';
