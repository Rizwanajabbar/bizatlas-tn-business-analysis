# BizAtlas TN -- Mapping Tamil Nadu's Business Landscape

**Tamil Nadu Company Master \| Registration Trends · Capital Structure ·
Company Status**

An independent data analytics project using publicly available Ministry
of Corporate Affairs (MCA) company master data to explore the company
landscape of Tamil Nadu. The project validates and prepares the source
data, creates analytical fields and measures, and presents the findings
through a four-page interactive Power BI dashboard.

```{=html}
<p align="center">
```
`<img src="screenshots/01-company-overview.png" alt="BizAtlas TN – Company Overview dashboard" width="100%">`{=html}
```{=html}
</p>
```
```{=html}
<p align="center">
```
**255,212 company records**   \|   **16 source columns**   \|   **4
dashboard pages**`<br>`{=html} **Data coverage: registrations up to 05
August 2026**
```{=html}
</p>
```

------------------------------------------------------------------------

## Table of Contents

-   [Project Overview](#1-project-overview)
-   [Problem Statement](#2-problem-statement)
-   [Project Objective](#3-project-objective)
-   [Business Questions](#4-business-questions)
-   [Dataset and Scope](#5-dataset-and-scope)
-   [Tools and Technologies](#6-tools-and-technologies)
-   [Project Workflow](#7-project-workflow)
-   [Data Import and Quality Checks](#8-data-import-and-quality-checks)
-   [Power Query Data Cleaning](#9-power-query-data-cleaning)
-   [Data Model and DAX](#10-data-model-and-dax)
-   [Power BI Dashboard Pages](#11-power-bi-dashboard-pages)
-   [Key Findings](#12-key-findings)
-   [Business Value](#13-business-value)
-   [Limitations and Validation
    Notes](#14-limitations-and-validation-notes)
-   [Repository Structure](#15-repository-structure)
-   [How to Explore the Project](#16-how-to-explore-the-project)
-   [Data Source and
    Acknowledgement](#17-data-source-and-acknowledgement)

## 1. Project Overview

The Ministry of Corporate Affairs (MCA), Government of India, maintains
company master information for companies incorporated under the
Companies Act. Each company is identified by a Corporate Identification
Number (CIN) and has attributes such as its name, Registrar of Companies
(ROC), legal category and class, capital, registration date, registered
office, listing status, company status and industrial classification.

**BizAtlas TN** focuses on the Tamil Nadu records in this public company
master dataset. It converts a large raw register into a structured
analytical dataset and a Power BI report that makes registration,
capital, industry and status patterns easier to explore.

> **Project positioning:** This is an independent academic data
> analytics project based on a static public-data extract. It is not an
> official MCA product and does not display live MCA records.

## 2. Problem Statement

Government company registers can contain blank fields, placeholder
values and inconsistent labels. During the database import for this
project, blank capital values appeared as zero and one record shifted
across columns because of a stray character in the company name. If
these issues are not identified and treated, figures such as total
capital, average capital, company age and registration trends can become
misleading.

The problem addressed by this project is to prepare a reliable
analytical dataset, document the cleaning decisions and present
registration, capital, industry and company-status patterns in a
dashboard. Incomplete fields and analyst assumptions must remain visible
so that the findings are not overstated.

## 3. Project Objective

Prepare and clean the Tamil Nadu company master dataset, then build a
four-page Power BI dashboard to analyse:

-   The number of registered companies and their current status.
-   Registration patterns across years, decades and months.
-   Authorised and paid-up capital, including typical company size.
-   Industry distribution and capital-size bands.
-   Legal structure, listing status and foreign-company records.

## 4. Business Questions

1.  How many companies are registered in Tamil Nadu, and what share is
    active?
2.  How have registrations changed by year, decade and month?
3.  How much authorised and paid-up capital do companies hold, and what
    is the median company size?
4.  How are companies distributed across capital-size bands and
    industries?
5.  Which industries have the largest number of companies, and which
    decades hold the most capital?
6.  What share of companies is struck off, under strike-off or
    liquidation, dissolved, merged or inactive?
7.  How many companies are listed, how many are foreign-linked, and what
    is the split between private, public and one person companies?
8.  How complete is the dataset, and which fields contain missing,
    placeholder or inferred values?

## 5. Dataset and Scope

  -----------------------------------------------------------------------------
  Attribute                           Details
  ----------------------------------- -----------------------------------------
  Dataset                             Tamil Nadu Company Master

  Source organisation                 Ministry of Corporate Affairs (MCA),
                                      Government of India

  Published through                   Government Open Data Platform --
                                      [data.gov.in](https://www.data.gov.in/)

  Source CSV                          `Tamil_Nadu_Company_Master.csv`

  Geographic scope                    Tamil Nadu

  Dataset size                        255,212 records × 16 columns

  Record grain                        One row per company (CIN)

  Registration-date coverage          1872 to 05 August 2026

  Database                            MySQL / MariaDB

  Database schema                     `tn_companies`

  Table                               `tamil_nadu_companies`

  Currency                            Indian rupees (₹)
  -----------------------------------------------------------------------------

### Source columns

The 16 source fields used in the analysis are:

1.  `CIN`
2.  `CompanyName`
3.  `CompanyROCcode`
4.  `CompanyCategory`
5.  `CompanySubCategory`
6.  `CompanyClass`
7.  `AuthorizedCapital`
8.  `PaidupCapital`
9.  `CompanyRegistrationdate`
10. `Registered_Office_Address`
11. `Listingstatus`
12. `CompanyStatus`
13. `CompanyStateCode`
14. `CompanyIndian/Foreign Company`
15. `nic_code`
16. `CompanyIndustrialClassification`

**Coverage note:** The extract ends on 05 August 2026. Therefore, 2026
is a partial year. The 2020s decade is also incomplete in this snapshot.

## 6. Tools and Technologies

  -----------------------------------------------------------------------
  Tool                                Purpose
  ----------------------------------- -----------------------------------
  CSV                                 Original source-data format

  MySQL / MariaDB                     Import, storage and row-count
                                      validation

  Power Query Editor                  Data profiling, cleaning and
                                      transformation

  DAX                                 Calculated columns and analytical
                                      measures

  Microsoft Power BI                  Data modelling, KPI cards, charts,
                                      slicers and dashboard navigation

  GitHub                              Project documentation and sharing
                                      of deliverables
  -----------------------------------------------------------------------

## 7. Project Workflow

``` text
MCA Company Master Data (CSV)
              |
              v
       MySQL / MariaDB
       Import and validation
              |
              v
        Power Query
      Profile and clean
              |
              v
             DAX
  Calculated columns and measures
              |
              v
          Power BI
      Four-page dashboard
              |
              v
           GitHub
  Documentation and deliverables
```

The imported row count was checked using a SQL `COUNT` query and
compared with the source CSV. The verified table contained **255,212
rows**.

## 8. Data Import and Quality Checks

The source CSV was imported into MySQL and connected to Power BI. The
original CSV was retained as the reference for validating the imported
values.

  ---------------------------------------------------------------------------------------
  Issue identified        Observation                         Treatment documented in the
                                                              project
  ----------------------- ----------------------------------- ---------------------------
  Blank capital values    23,449 blank `AuthorizedCapital`    Created
  imported as zero        and `PaidupCapital` values appeared `AuthorizedCapital_Clean`
                          as zero after import                and `PaidupCapital_Clean`;
                                                              set values to null for the
                                                              23,449 `Not Available`
                                                              category records. Genuine
                                                              zero values were retained.

  One shifted record      `SWINTON ESTATES COMPANY LIMITED`   Corrected affected fields
                          contained a trailing backslash that by referring to the
                          shifted following fields during     original CSV.
                          import                              

  Wrong data types        Registration date imported as text  Converted registration date
                          and cleaned paid-up capital was     to Date and capital columns
                          text                                to decimal numbers.

  Older identifier format 23,449 records had 6--8 character   Retained these records and
                          identifiers rather than a           labelled applicable blank
                          21-character CIN, with several      text fields
                          other fields incomplete             `Not Available`; capital
                                                              blanks remained null.
  ---------------------------------------------------------------------------------------

## 9. Power Query Data Cleaning

Data preparation was carried out in Power Query. Columns were profiled
for data types, blanks, errors, duplicates, inconsistent values, hidden
characters and outliers. Text columns were checked with Trim and Clean.
Verified issues were corrected, and **no company rows were deleted**.

  ------------------------------------------------------------------------
  Column / field                      Cleaning or treatment
  ----------------------------------- ------------------------------------
  `CIN`                               Text type; Trim and Clean. 255,212
                                      unique identifiers were retained,
                                      including 23,449 shorter legacy
                                      identifiers.

  `CompanyName`                       Trim, Clean and uppercase. Repeated
                                      names were retained because they can
                                      belong to different CINs.

  `CompanyROCcode`                    Trim and Clean; corrected the value
                                      affected by the shifted record.

  `CompanyCategory`                   Blank values replaced with
                                      `Not Available`.

  `CompanySubCategory`                Blank values replaced with
                                      `Not Available`; label
                                      capitalisation standardised.

  `CompanyClass`                      Blank values replaced with
                                      `Not Available`.

  `AuthorizedCapital`                 Used `AuthorizedCapital_Clean`;
                                      missing values represented as null,
                                      genuine zeros retained.

  `PaidupCapital`                     Used `PaidupCapital_Clean`; missing
                                      values represented as null, genuine
                                      zeros retained. 125 records where
                                      paid-up capital exceeded authorised
                                      capital were retained and noted.

  `CompanyRegistrationdate`           Converted to Date. The 39 `1/1/1111`
                                      placeholder dates were retained as
                                      source placeholders and excluded
                                      from age/year-based measures. The
                                      one `11/11/1111` record was replaced
                                      with 4 May 1995 based on an external
                                      search.

  `Registered_Office_Address`         Trim and Clean; repeated spaces
                                      collapsed; Capitalize Each Word
                                      applied. Source value `NA` retained.

  `Listingstatus`                     Blank values replaced with
                                      `Not Available`.

  `CompanyStatus`                     Checked; original status values
                                      retained and grouped in the model.

  `CompanyStateCode`                  Standardised to `Tamil Nadu`; hidden
                                      from the report because it had no
                                      analytical value.

  `CompanyIndian/Foreign Company`     `91` and blank values mapped to
                                      India based on country-code/address
                                      assumptions; literal `Blank` changed
                                      to `Not Available`. These are
                                      analyst assumptions.

  `nic_code`                          Blank values changed to `NA`; hidden
                                      because no usable NIC codes were
                                      present. Industry analysis uses
                                      `CompanyIndustrialClassification`.

  `CompanyIndustrialClassification`   Trim and Clean; eight Manufacturing
                                      sub-classes grouped into one
                                      category in the model.
  ------------------------------------------------------------------------

**Data preparation note:** The project report records certain
analyst-applied corrections and inferred country values. These are not
original MCA source values and are described again under [Limitations
and Validation Notes](#14-limitations-and-validation-notes).

## 10. Data Model and DAX

Calculated columns and measures were added to make the dashboard fields
easier to interpret and compare.

### Calculated columns

  -----------------------------------------------------------------------
  Calculated column                   Purpose
  ----------------------------------- -----------------------------------
  Registration Year                   Extracts the registration year for
                                      yearly analysis.

  Registration Month Number           Provides month order for correct
                                      sorting.

  Registration Month Name             Displays readable month names.

  Registration Decade                 Groups registration years by
                                      decade.

  Company Age                         Approximate years from registration
                                      to the 05 August 2026 data cut-off.

  Status Group                        Groups 18 company statuses into six
                                      readable groups.

  Capital Size Band                   Groups authorised capital into
                                      defined size bands.

  Capital Band Sort                   Sorts capital bands in the intended
                                      order.

  Industry Group                      Combines eight Manufacturing
                                      sub-classes into one group,
                                      resulting in 13 industry groups.
  -----------------------------------------------------------------------

### Measure groups

-   **Company overview:** Total Companies, Active Companies, Active
    Percentage.
-   **Capital:** Total Authorised Capital, Total Paid-up Capital,
    Paid-up Capital Percentage, median and average capital, and company
    counts with capital data.
-   **Status and structure:** Struck Off Companies, Struck Off
    Percentage, Listed Companies, Foreign Companies and Not Available
    Category.
-   **Registration trends:** Latest Year Registrations (2025), Previous
    Year Registrations (2024), YoY Growth %, Registrations Since 2020,
    Average Company Age and Companies with Valid Registration Dates.
-   **Industry:** Total Industries.

**Definition notes:** 2025 is treated as the latest full registration
year because 2026 is incomplete. Placeholder dates are excluded from age
and valid-date calculations using the report's Registration Year filter.

## 11. Power BI Dashboard Pages

The Power BI report contains four pages. Each page includes navigation,
relevant slicers, KPI cards, charts and an insights panel.

### Page 1 -- Company Overview

**Purpose:** A high-level view of company count, active share,
registration activity, company status and leading industries.

![Company Overview dashboard
screenshot]("C:\Users\Lenovo\Desktop\Screenshots\Page1_Overview.png")

**Displayed KPIs**

  Indicator                               Value
  -------------------------- ------------------
  Total companies                       255,212
  Active companies                      164,805
  Active percentage                       64.6%
  Total authorised capital     ₹9.68 lakh crore

**Visuals and filters** - Registrations by year -- line chart. - Company
status group -- donut chart. - Top industries -- bar chart. - Slicers:
Registration Decade, ROC Code and Company Class.

**Key insights** - 64.58% of companies are active, while 32.17% are
classified as struck off. - Total authorised capital is approximately
₹9.68 trillion. - Business Services is the leading industry, followed by
Trading and Community & Social Services.

### Page 2 -- Registration Trends

**Purpose:** Understand when companies were registered and compare
annual, decade-wise and month-wise patterns.

### Page 1 – Company Overview

![Company Overview Dashboard](Screenshot/Page1_Overview.png)

**Displayed KPIs**

  Indicator                                      Value
  --------------------------------------- ------------
  2025 registrations (latest full year)         19,607
  YoY growth (2025 vs 2024)                      32.4%
  Registrations since 2020                      97,895
  Average company age                       14.1 years

**Visuals and filters** - Year-wise registration -- line chart. -
Decade-wise registrations -- bar chart. - Month-wise registration -- bar
chart. - Slicers: Registration Decade, Company Category and Status
Group.

**Key insights** - Registrations reached approximately 20K in 2025, a
32.37% increase compared with 2024. - The 2020s recorded the highest
number of registrations in the available snapshot, followed by the
2010s. - March has the highest number of registrations among the months
displayed.

### Page 3 -- Capital & Industry

**Purpose:** Compare authorised and paid-up capital, capital-size bands
and industry distribution.

![Capital and Industry dashboard
screenshot](screenshots/03-capital-and-industry.png)

**Displayed KPIs**

  Indicator                                               Value
  ------------------------------------------ ------------------
  Total authorised capital                     ₹9.68 lakh crore
  Median authorised capital                            ₹10 lakh
  Total paid-up capital                        ₹5.87 lakh crore
  Paid-up percentage of authorised capital                60.6%

**Visuals and filters** - Companies by industry -- bar chart (top 8
groups). - Companies by capital size -- bar chart. - Authorised vs
paid-up capital by industry -- comparison chart (top 8 groups). -
Slicers: Registration Decade, Industry Group, Company Class and Status
Group.

**Key insights** - Total authorised capital is approximately ₹9.68
trillion, while total paid-up capital is approximately ₹5.87 trillion. -
Paid-up capital represents approximately 60.61% of total authorised
capital. - The ₹1--10 lakh capital band contains the highest number of
companies among the displayed capital categories.

### Page 4 -- Status & Structure

**Purpose:** Explore company status, legal class, listing status,
foreign-company records and incomplete category information.

![Status and Structure dashboard
screenshot](screenshots/04-status-and-structure.png)

**Displayed KPIs**

  Indicator                                     Value
  ------------------------ --------------------------
  Struck-off percentage      32.2% (82,113 companies)
  Listed companies                                633
  Foreign companies                               344
  Category not available                       23,449

**Visuals and filters** - Company status -- bar chart (top 10 of 18
statuses). - Companies by class -- column chart. - Listing status --
donut chart. - Slicers: Status Group, Listing Status and ROC Code.

**Key insights** - 32.17% of companies are classified as struck off in
the dataset. - The dashboard includes 633 listed companies and 344
foreign-company records. - Unlisted companies account for 90.56% of the
total.

## 12. Key Findings

-   The dataset contains 255,212 Tamil Nadu company records.
-   Active companies account for 64.6% of records; struck-off companies
    account for approximately 32.2%.
-   Registrations reached 19,607 in 2025, up 32.37% from 2024.
-   The 2020s contain 97,895 registrations in the available snapshot;
    the decade is incomplete because the extract ends in August 2026.
-   Total authorised capital is approximately ₹9.68 lakh crore and total
    paid-up capital is approximately ₹5.87 lakh crore.
-   Median authorised capital is ₹10 lakh, which is more representative
    of a typical company than the mean in this skewed distribution.
-   Business Services is the largest industry group by company count.
-   Unlisted companies represent 90.56% of the records.

## 13. Business Value

The dashboard can support exploratory analysis by helping users:

-   Track company formation by year, decade and month.
-   Compare active, struck-off and other company-status groups.
-   Examine capital size bands and median capital rather than relying
    only on totals.
-   Identify industries with larger company counts and capital levels.
-   Understand the listing and legal-class composition of the register.
-   Identify incomplete fields that may require further data-quality
    review.

The dashboard is an analytical aid for exploration and comparison, not a
basis for official regulatory decisions.

## 14. Limitations and Validation Notes

1.  **Static snapshot:** Figures describe the downloaded CSV snapshot,
    not live MCA records.
2.  **Incomplete records:** 23,449 records (9.2%) lack category,
    subcategory, class, listing status and capital fields. Capital
    measures cover the 231,763 companies with capital data.
3.  **Placeholder dates:** 39 records contain `1/1/1111`; these are
    excluded from age and valid-date measures. One `11/11/1111` record
    was replaced with 4 May 1995 based on an external search; this date
    is not in the source file.
4.  **Partial year:** 2026 data ends on 05 August 2026. The 2020s decade
    is therefore incomplete. Year-on-year growth compares 2025 with
    2024.
5.  **Inferred country values:** India was assigned to records showing
    `91` and to blank country values based on the registered-office
    address. These are analyst assumptions. The foreign-company count
    depends on this source field.
6.  **Capital anomalies:** 1,425 companies have zero authorised capital;
    18,338 have zero paid-up capital; and 125 have paid-up capital
    greater than authorised capital. These records were retained as in
    the source.
7.  **Monthly chart:** The month-wise chart covers all registration
    years, including partial 2026, and represents an overall monthly
    pattern rather than one specific year.
8.  **Manual address correction:** The registered-office pincode
    `000000` for `SWINTON ESTATES COMPANY LIMITED` was replaced with
    `600001` by the analyst. The corrected value is not in the source
    file.
9.  **Skewed capital:** Mean authorised capital (₹4.18 crore) is much
    higher than median authorised capital (₹10 lakh). The median is more
    representative of a typical company.
10. **Analyst-defined groups:** Status Group, Capital Size Band and
    Industry Group are custom groupings created for analysis and
    readability.
11. **Company age:** Age is calculated using calendar years up to 05
    August 2026 and is approximate.
12. **Industry coding:** `nic_code` contains no usable NIC codes.
    Industry analysis uses `CompanyIndustrialClassification`.

Before using the results for formal reporting, placeholder dates,
inferred country values and incomplete records should be validated
against the live MCA register.

## 15. Repository Structure

The repository is organised to keep documentation, data, report files
and dashboard screenshots easy to find.

``` text
BizAtlas-TN/
│
├── README.md
│
├── data/
│   ├── Tamil_Nadu_Company_Master_Cleaned.csv
│   └── Tamil_Nadu_Company_Master_Cleaned.zip
│
├── report/
│   └── Tamil_Nadu_Company_Master_Power_BI_Project_Report.docx
│
├── powerbi/
│   └── Tamil_Nadu_Company_Master.pbix
│
└── screenshots/
    ├── 01-company-overview.png
    ├── 02-registration-trends.png
    ├── 03-capital-and-industry.png
    └── 04-status-and-structure.png
```

Update the file names above if your uploaded repository uses different
names. If the `.pbix` file is published as a GitHub Release asset, add
its release link here rather than placing a non-existent file path in
the repository tree.

**GitHub file-size note:** The project report records the cleaned CSV at
approximately 77 MB and its ZIP at approximately 13 MB. The Power BI
file is approximately 32 MB. The ZIP is suitable for the normal browser
upload limit described in the report; the `.pbix` can be linked as a
Release asset.

## 16. How to Explore the Project

1.  Start with this README to understand the scope, methods and
    limitations.
2.  Review the project report in the `report/` folder.
3.  Download and extract the cleaned dataset from `data/`.
4.  Download the `.pbix` file from the `powerbi/` folder or the linked
    GitHub Release.
5.  Open the report in Microsoft Power BI Desktop.
6.  Navigate through the four dashboard pages and use the slicers to
    explore the data.

## 17. Data Source and Acknowledgement

The company master data was obtained from the **Ministry of Corporate
Affairs (MCA), Government of India**, through the Government of India's
Open Data Platform:

-   [Open Government Data Platform India --
    data.gov.in](https://www.data.gov.in/)

The MCA is the source of the company master data. Data preparation,
analysis, calculated groupings, dashboard design and interpretations in
BizAtlas TN are part of this independent academic project.

------------------------------------------------------------------------

**Project:** BizAtlas TN -- Mapping Tamil Nadu's Business Landscape\
**Analysis:** Tamil Nadu Company Master Data\
**Tools:** MySQL / MariaDB · Power Query · DAX · Power BI\
**Dataset snapshot:** 05 August 2026
