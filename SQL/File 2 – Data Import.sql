USE tn_companies;

LOAD DATA LOCAL INFILE
'C:/Users/Lenovo/Downloads/Tamil_Nadu_Company_Master.csv'

INTO TABLE tamil_nadu_companies

CHARACTER SET utf8mb4

FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'

LINES TERMINATED BY '\r\n'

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
SELECT COUNT(*) 
FROM tamil_nadu_companies;