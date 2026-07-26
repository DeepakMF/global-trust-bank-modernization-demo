-- ============================================================================
-- Global Trust Bank Modernization Demo
-- PostgreSQL Database Setup
--
-- Purpose
-- -------
-- This script demonstrates how data from a DB2 unload file can be loaded
-- into a PostgreSQL table as part of a mainframe modernization project.
--
-- Author : Deepak Kumar
-- Project: Global Trust Bank Modernization Demo
-- ============================================================================


-- ============================================================================
-- STEP 1 : Create the ACCOUNT table
-- ============================================================================

DROP TABLE IF EXISTS account;

CREATE TABLE account
(
    account_no      CHAR(10) PRIMARY KEY,
    customer_name   VARCHAR(100),
    account_type    VARCHAR(20),
    balance         NUMERIC(12,2),
    branch_code     CHAR(5)
);


-- ============================================================================
-- STEP 2 : Prepare a DB2 Unload File
-- ============================================================================

-- Create a text file named:
--
--      db2_account_unload.txt
--
-- Copy the following records into the file.
--
-- ---------------------------------------------------------------------------
-- 1000000001|John Smith|Savings|2500.75|BR001
-- 1000000002|Alice Brown|Current|4200.00|BR002
-- 1000000003|David Wilson|Savings|1895.50|BR001
-- 1000000004|Emma Taylor|Current|7500.00|BR003
-- 1000000005|Michael Johnson|Savings|980.25|BR002
-- ---------------------------------------------------------------------------
--
-- Save the file.


-- ============================================================================
-- STEP 3 : Open pgAdmin
-- ============================================================================

-- Connect to your PostgreSQL server.


-- ============================================================================
-- STEP 4 : Select the Database
-- ============================================================================

-- Servers
--    PostgreSQL
--       Databases
--          globaltrustbank
--             Schemas
--                public
--                   Tables
--                      account


-- ============================================================================
-- STEP 5 : Import the DB2 Unload File
-- ============================================================================

-- Right-click the ACCOUNT table.

-- Select

--      Import/Export Data...


-- ============================================================================
-- STEP 6 : Configure the Import
-- ============================================================================

-- Import/Export
--      Import

-- Filename
--      Browse and select
--
--      db2_account_unload.txt

-- Format
--      Text

-- Encoding
--      UTF-8

-- Delimiter
--      |

-- Header
--      No

-- Quote
--      Leave Empty

-- Escape
--      Leave Empty

-- NULL String
--      Leave Empty

-- Click
--
--      OK


-- ============================================================================
-- STEP 7 : Verify the Imported Data
-- ============================================================================

SELECT *
FROM account;


-- ============================================================================
-- Expected Output
-- ============================================================================

-- ACCOUNT_NO   CUSTOMER_NAME      ACCOUNT_TYPE   BALANCE   BRANCH_CODE
-- --------------------------------------------------------------------
-- 1000000001   John Smith         Savings        2500.75   BR001
-- 1000000002   Alice Brown        Current        4200.00   BR002
-- 1000000003   David Wilson       Savings        1895.50   BR001
-- 1000000004   Emma Taylor        Current        7500.00   BR003
-- 1000000005   Michael Johnson    Savings         980.25   BR002


-- ============================================================================
-- Modernization Note
-- ============================================================================

-- In many enterprise modernization projects, data is migrated from DB2 to
-- PostgreSQL using unload files. A common migration approach is:
--
--        DB2 Table
--             |
--             V
--      DB2 Unload File (.txt)
--             |
--             V
--      PostgreSQL Import
--             |
--             V
--      PostgreSQL Table
--
-- This demo uses pgAdmin's Import feature to simulate a typical data migration
-- workflow. For very large production datasets, PostgreSQL's COPY command is
-- generally preferred because it offers significantly better performance.
--
-- ============================================================================
