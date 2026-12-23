-- AlterEnum
ALTER TYPE "DocumentStatus" ADD VALUE 'CANCELLED';

-- AlterTable
-- The DEFAULT is intentionally kept so inserts that omit the column (including
-- those from the previous application version) still succeed.
ALTER TABLE "Envelope" ADD COLUMN "signatureLevel" TEXT NOT NULL DEFAULT 'SES';
