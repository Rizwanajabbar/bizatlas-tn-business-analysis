DROP TABLE IF EXISTS tn_companies.tamil_nadu_company_master;
SHOW VARIABLES LIKE 'local_infile';
USE tn_companies;

CREATE TABLE tamil_nadu_company_master (
    CIN VARCHAR(25),
    CompanyName TEXT,
    CompanyROCcode VARCHAR(100),
    CompanyCategory VARCHAR(100),
    CompanySubCategory VARCHAR(100),
    CompanyClass VARCHAR(100),
    AuthorizedCapital BIGINT,
    PaidupCapital BIGINT,
    CompanyRegistrationdate VARCHAR(30),
    Registered_Office_Address TEXT,
    Listingstatus VARCHAR(50),
    CompanyStatus VARCHAR(100),
    CompanyStateCode VARCHAR(50),
    CompanyIndian_Foreign VARCHAR(50),
    nic_code VARCHAR(50),
    CompanyIndustrialClassification VARCHAR(255)
);
LOAD DATA LOCAL INFILE 'C:/Users/Lenovo/Downloads/Tamil_Nadu_Company_Master.csv'
INTO TABLE tn_companies.tamil_nadu_company_master
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
SELECT COUNT(*)
FROM tn_companies.tamil_nadu_company_master;
SHOW WARNINGS;
DROP TABLE tamil_nadu_company_master;
SHOW VARIABLES LIKE 'max_allowed_packet';
SET GLOBAL max_allowed_packet = 67108864;
SHOW VARIABLES LIKE 'max_allowed_packet';
SHOW GLOBAL VARIABLES LIKE 'local_infile';
USE tn_companies;
SHOW DATABASES;
USE tn_companies;

CREATE TABLE tamil_nadu_companies (
    CIN VARCHAR(30),
    CompanyName TEXT,
    CompanyROCcode VARCHAR(50),
    CompanyCategory VARCHAR(100),
    CompanySubCategory VARCHAR(100),
    CompanyClass VARCHAR(100),
    AuthorizedCapital DECIMAL(20,2),
    PaidupCapital DECIMAL(20,2),
    CompanyRegistrationdate_date VARCHAR(30),
    Registered_Office_Address TEXT,
    Listingstatus VARCHAR(50),
    CompanyStatus VARCHAR(100),
    CompanyStateCode VARCHAR(50),
    CompanyIndianForeignCompany VARCHAR(100),
    nic_code VARCHAR(50),
    CompanyIndustrialClassification TEXT
);

SHOW TABLES;