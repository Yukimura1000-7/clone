-- Migration: Add IsActive column to Warehouse table
-- Date: 2026-01-XX
-- Description: Adds IsActive boolean field to track warehouse status (active/stopped)

ALTER TABLE "Warehouse" 
ADD COLUMN "IsActive" boolean NOT NULL DEFAULT true;

-- Update existing warehouses to be active by default
UPDATE "Warehouse" SET "IsActive" = true WHERE "IsActive" IS NULL;

COMMENT ON COLUMN "Warehouse"."IsActive" IS 'Indicates whether the warehouse is currently active (true) or stopped (false)';
