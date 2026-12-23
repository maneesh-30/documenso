-- AlterTable
-- The DEFAULT is intentionally kept so inserts that do not set the column still succeed.
ALTER TABLE "Envelope" ADD COLUMN "signatureLevel" TEXT NOT NULL DEFAULT 'SES';

-- AlterTable
-- Every new column is nullable or carries a database default so existing inserts keep working.
ALTER TABLE "SubscriptionClaim" ADD COLUMN     "apiQuota" INTEGER,
ADD COLUMN     "apiRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN     "documentQuota" INTEGER,
ADD COLUMN     "documentRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN     "emailQuota" INTEGER,
ADD COLUMN     "emailRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN     "emailTransportId" TEXT,
ADD COLUMN     "recipientCount" INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE "OrganisationClaim" ADD COLUMN     "apiQuota" INTEGER,
ADD COLUMN     "apiRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN     "documentQuota" INTEGER,
ADD COLUMN     "documentRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN     "emailQuota" INTEGER,
ADD COLUMN     "emailRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN     "emailTransportId" TEXT,
ADD COLUMN     "recipientCount" INTEGER NOT NULL DEFAULT 0;

-- Backfill the internal claim rows. A recipientCount of 0 means unlimited and
-- empty rate limit arrays mean no limits, so self-hosters are unaffected.
UPDATE "SubscriptionClaim"
SET "recipientCount" = 0,
    "documentRateLimits" = '[]'::jsonb,
    "emailRateLimits" = '[]'::jsonb,
    "apiRateLimits" = '[]'::jsonb
WHERE "id" IN ('free', 'individual', 'team', 'earlyAdopter', 'platform', 'enterprise');
