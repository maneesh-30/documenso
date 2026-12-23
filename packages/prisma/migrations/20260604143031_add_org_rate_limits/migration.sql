-- AlterTable
-- Columns may already exist from an earlier release, so add them only if missing.
-- The defaults are intentionally kept so older versions can keep creating claims
-- without supplying these columns.
ALTER TABLE "OrganisationClaim" ADD COLUMN IF NOT EXISTS "apiQuota" INTEGER,
ADD COLUMN IF NOT EXISTS "apiRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS "documentQuota" INTEGER,
ADD COLUMN IF NOT EXISTS "documentRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS "emailQuota" INTEGER,
ADD COLUMN IF NOT EXISTS "emailRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS "recipientCount" INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE "SubscriptionClaim" ADD COLUMN IF NOT EXISTS "apiQuota" INTEGER,
ADD COLUMN IF NOT EXISTS "apiRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS "documentQuota" INTEGER,
ADD COLUMN IF NOT EXISTS "documentRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS "emailQuota" INTEGER,
ADD COLUMN IF NOT EXISTS "emailRateLimits" JSONB NOT NULL DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS "recipientCount" INTEGER NOT NULL DEFAULT 0;

-- CreateTable
CREATE TABLE IF NOT EXISTS "OrganisationMonthlyStat" (
    "id" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    "organisationId" TEXT NOT NULL,
    "period" TEXT NOT NULL,
    "documentCount" INTEGER NOT NULL DEFAULT 0,
    "emailCount" INTEGER NOT NULL DEFAULT 0,
    "apiCount" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "OrganisationMonthlyStat_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX IF NOT EXISTS "OrganisationMonthlyStat_organisationId_idx" ON "OrganisationMonthlyStat"("organisationId");

-- CreateIndex
CREATE UNIQUE INDEX IF NOT EXISTS "OrganisationMonthlyStat_organisationId_period_key" ON "OrganisationMonthlyStat"("organisationId", "period");

-- AddForeignKey
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'OrganisationMonthlyStat_organisationId_fkey'
          AND conrelid = '"OrganisationMonthlyStat"'::regclass
    ) THEN
        ALTER TABLE "OrganisationMonthlyStat" ADD CONSTRAINT "OrganisationMonthlyStat_organisationId_fkey" FOREIGN KEY ("organisationId") REFERENCES "Organisation"("id") ON DELETE CASCADE ON UPDATE CASCADE;
    END IF;
END $$;
