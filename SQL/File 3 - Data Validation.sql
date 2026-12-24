LOAD DATA LOCAL INFILE
'C:/Users/Lenovo/Downloads/Tamil_Nadu_Company_Master.csv'
INTO TABLE tamil_nadu_companies
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    CIN,
    CompanyName,
    CompanyROCcode,
    CompanyCategory,
    CompanySubCategory,
    CompanyClass,
    AuthorizedCapital,
    PaidupCapital,
    CompanyRegistrationdate_date,
    Registered_Office_Address,
    Listingstatus,
    CompanyStatus,
    CompanyStateCode,
    CompanyIndianForeignCompany,
    nic_code,
    CompanyIndustrialClassification
);
SELECT COUNT(*) AS Total_Companies
FROM tn_companies.tamil_nadu_companies;
USE tn_companies;
SELECT 
  SUM(AuthorizedCapital IS NULL) AS null_count,
  SUM(AuthorizedCapital = 0) AS zero_count
FROM tn_companies.tamil_nadu_companies;