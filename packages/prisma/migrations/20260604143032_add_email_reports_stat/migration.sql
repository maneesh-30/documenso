-- AlterTable
ALTER TABLE "OrganisationMonthlyStat" ADD COLUMN IF NOT EXISTS "emailReports" INTEGER NOT NULL DEFAULT 0;
