-- AlterTable
ALTER TABLE "SubscriptionClaim" ADD COLUMN     "apiQuota" INTEGER,
ADD COLUMN     "apiRateLimits" JSONB NOT NULL DEFAULT '[]',
ADD COLUMN     "documentQuota" INTEGER,
ADD COLUMN     "documentRateLimits" JSONB NOT NULL DEFAULT '[]',
ADD COLUMN     "emailQuota" INTEGER,
ADD COLUMN     "emailRateLimits" JSONB NOT NULL DEFAULT '[]',
ADD COLUMN     "emailTransportId" TEXT,
ADD COLUMN     "recipientCount" INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE "OrganisationClaim" ADD COLUMN     "apiQuota" INTEGER,
ADD COLUMN     "apiRateLimits" JSONB NOT NULL DEFAULT '[]',
ADD COLUMN     "documentQuota" INTEGER,
ADD COLUMN     "documentRateLimits" JSONB NOT NULL DEFAULT '[]',
ADD COLUMN     "emailQuota" INTEGER,
ADD COLUMN     "emailRateLimits" JSONB NOT NULL DEFAULT '[]',
ADD COLUMN     "emailTransportId" TEXT,
ADD COLUMN     "recipientCount" INTEGER NOT NULL DEFAULT 0;
