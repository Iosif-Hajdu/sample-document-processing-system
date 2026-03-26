-- ============================================================================
-- CONVERTED SQL STATEMENTS CATALOG (PostgreSQL)
-- Source: DocumentProcessor.Web Application
-- Conversion Date: 2026-03-26
-- Description: PostgreSQL-compatible versions of all SQL statements extracted
--              from the MS SQL Server codebase.
-- ============================================================================
--
-- CONVERSION SUMMARY:
--   Total statements processed: 1
--   Statements converted by DMS MCP tool: 0
--   Statements manually converted (DMS failure): 1
--
-- DMS TOOL DETAILS:
--   Migration Project: arn:aws:dms:us-east-1:475920820291:migration-project:KR3DPSYQNRFWFAJEI2XPJCNYQI
--   Database: DPS
--   Schema: dbo
--   Region: us-east-1
--
-- ============================================================================

-- Statement #1: CREATE TABLE DDL (PostgreSQL format)
-- Conversion Method: DMS_FAILURE_MANUAL_CONVERSION_WITH_LOWERCASE_SCHEMA
-- DMS Failure Reason: DMS completed all workflow steps (create_metadata_model,
--   convert_metadata_model, extract_converted_sql) successfully but returned
--   converted_sql_count=0 with message "No converted SQL found in target
--   metadata models".
-- DMS Schema Mapping: source dbo.Documents -> target "documents" (confirmed
--   via schema_mapping_tool)
-- Manual Conversion Applied:
--   - Schema: dbo -> dps_dbo (matching EF Core migration schema)
--   - Table: Documents -> documents (lowercase, matching DMS schema mapping)
--   - Columns: All converted to lowercase
--   - Type Mappings:
--     UNIQUEIDENTIFIER -> UUID
--     NVARCHAR(MAX) -> TEXT
--     INT -> INTEGER
--     BIGINT -> BIGINT (unchanged)
--
-- Original MS SQL Server Statement:
-- CREATE TABLE [dbo].[Documents] (
--     [Id] UNIQUEIDENTIFIER NOT NULL PRIMARY KEY,
--     [FileName] NVARCHAR(MAX) NOT NULL,
--     [OriginalFileName] NVARCHAR(MAX) NOT NULL,
--     [FileExtension] NVARCHAR(MAX) NOT NULL,
--     [FileSize] BIGINT NOT NULL,
--     [ContentType] NVARCHAR(MAX) NOT NULL,
--     [StoragePath] NVARCHAR(MAX) NOT NULL,
--     [Status] INT NOT NULL,
--     [Summary] NVARCHAR(MAX) NULL,
--     [UploadedBy] NVARCHAR(MAX) NOT NULL,
--     [IsDeleted] INT NOT NULL DEFAULT 0
-- );

CREATE TABLE dps_dbo.documents (
    id UUID NOT NULL PRIMARY KEY,
    filename TEXT NOT NULL,
    originalfilename TEXT NOT NULL,
    fileextension TEXT NOT NULL,
    filesize BIGINT NOT NULL,
    contenttype TEXT NOT NULL,
    storagepath TEXT NOT NULL,
    status INTEGER NOT NULL,
    summary TEXT NULL,
    uploadedby TEXT NOT NULL,
    isdeleted INTEGER NOT NULL DEFAULT 0
);
