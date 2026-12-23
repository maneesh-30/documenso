-- AlterEnum
-- Add CANCELLED so this version can read rows holding it. Nothing in this release writes it.
ALTER TYPE "DocumentStatus" ADD VALUE 'CANCELLED';
