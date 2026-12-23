-- AlterTable
-- Additive only: the column keeps a database-level default of 'SES' so inserts that
-- omit signatureLevel (including from the previous release) keep succeeding.
ALTER TABLE "Envelope" ADD COLUMN "signatureLevel" TEXT NOT NULL DEFAULT 'SES';

-- Backfill existing rows (explicit, in case any row was left without a value).
UPDATE "Envelope" SET "signatureLevel" = 'SES' WHERE "signatureLevel" IS NULL;
