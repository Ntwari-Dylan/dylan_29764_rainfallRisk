
# Rwanda Rainfall Monitoring and Flood Risk Assessment System

## 1. Project Information

- **Student:** Ishimwe Ntwari Dylan
- **Student ID:** 29764
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Institution:** Adventist University of Central Africa (AUCA)
- **Academic Year:** 2026–2027, Semester I
- **Instructor:** Eric Maniraguha
- **Group:** Group I
- **Oracle PDB:** `GROUPI_29764_DYLAN_RAINRISK_DB`
- **Main Schema:** `DYLAN_ADMIN`
- **Reporting Schema:** `RAINFALL_BI`

## 2. Project Overview

The Rwanda Rainfall Monitoring and Flood Risk Assessment System is an academic database project developed using Oracle Database and PL/SQL.

The project focuses on storing, organising, analysing, and reporting rainfall observations from different administrative areas in Rwanda.

The system uses rainfall observations to support monitoring and identify records that may require further attention based on configured rainfall thresholds.

It also provides a Power BI dashboard connected to the Oracle database to help users explore rainfall patterns, compare administrative areas, and analyse rainfall over time.

**Note:** This is an academic monitoring and analytics system. A threshold alert means that a configured rule has been crossed. It is not a validated flood prediction or an official flood warning.

## 3. Problem Statement

Rainfall information can be difficult to analyse when it is stored in separate files or presented without a structured database.

Without proper organisation, it becomes harder to compare rainfall between administrative areas, identify changes over time, and monitor observations that exceed specified levels.

This project addresses the problem by developing an Oracle database system for organising rainfall information and providing analytical reporting through Power BI.

## 4. Project Objectives

### Main Objective

To design and implement an Oracle database system using PL/SQL for Rwanda rainfall monitoring and flood-risk-related analysis.

### Specific Objectives

1. Obtain and document a rainfall dataset covering Rwanda.
2. Organise rainfall information into structured database tables.
3. Apply database validation and PL/SQL business logic.
4. Support monitoring through configurable rainfall thresholds.
5. Maintain appropriate database security and auditing.
6. Connect a reporting tool to Oracle for data visualisation.
7. Present rainfall trends and summaries through an interactive dashboard.

## 5. Dataset and Data Source

- **Dataset:** Rwanda: Rainfall Indicators at Subnational Level
- **Publisher:** World Food Programme (WFP), through the Humanitarian Data Exchange (HDX).
- **Underlying data:** CHIRPS version 2.
- **Coverage:** Rwanda.
- **Temporal aggregation:** Ten-day periods (dekads).
- **Dataset size:** Approximately 58,680 rows.
- **Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0).

**Dataset link:**  
https://huggingface.co/datasets/electricsheepafrica/africa-rwa-rainfall-subnational

### Main Dataset Fields

Some of the dataset fields include:

- `date`
- `adm_level`
- `adm_id`
- `pcode`
- `n_pixels`
- `rfh`
- `rfh_avg`
- `r1h`
- `r1h_avg`

### Dataset Limitations

The dataset contains satellite-estimated rainfall information. It should not be treated as direct rain-gauge measurements.

Rainfall observations alone do not confirm that flooding occurred. Further geographical, environmental, and historical information would be needed for validated flood-risk prediction.


## 6. Business Process Modeling – Phase I

The selected business process is **Rainfall Monitoring**.

The process follows these general steps:

1. Obtain rainfall data from the WFP dataset.
2. Import the data into the database workflow.
3. Validate and organise rainfall records.
4. Store valid rainfall observations in Oracle.
5. Analyse observations using configured rainfall thresholds.
6. Record relevant monitoring results.
7. Present the information through reports and the Power BI dashboard.

- **Modeling Tool:** diagrams.net (draw.io).

### Business Process Diagram

The business process diagram was created using diagrams.net.

[View Rainfall Monitoring Business Process Diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&highlight=0000ff&edit=_blank&layers=1&nav=1&title=rainfall_business_process.drawio&dark=auto#R%3Cmxfile%3E%3Cdiagram%20id%3D%22prtHgNgQTEPvFCAcTncT%22%20name%3D%22Page-1%22%3E3VzbUuM4EP2aVDEPsxXfcnmEBIbZBYZNhgEehSVsLYqVkhWSzNev5FviC4nxRLbLT0RtuS139%2BkjtWR6xmSx%2BcbA0r2lEJGe3oebnjHt6bpmDMbij5RsQ8mgHwkchmHUaSeY498oEvYj6QpD5Kc6ckoJx8u00Kaeh2yekgHG6Drd7ZWS9FOXwEE5wdwGJC99xJC7oXSkD3fya4QdN36yFr%2FwAsSdozfxXQDpek9kXPaMCaOUh78Wmwki0nixXcL7rj64mgyMIY%2BXuQHebbZ3%2Fwzt4ejlZv3uQ3R7bX3Vxnk1kWafb2Mj%2BGu8IMATrQuXL4gQauKn7WICb8CWruSNPgf2W9y6YMgXrryPtWoZ0S2QAdKX%2BijDv6nHAYkEQg%2FjURzo6R5z%2BYioWzjGd0BW0RhnAHuvIHjjW%2BphLu7yHNG4Z9RGvh%2F1R4yjzd5rRqb6hugCcbYVXdw9bw76ke%2FWO9fr49ihsZ64vc20QRR6TqJ85x3xI3LQJ5wVK9531kGvHnXhAWN%2FZOfHq3shOLuePn2pZNPEPCmb9tM2PYUJZ2v279Pj3wvn7XpDTH30NH59%2FDoI9SKYQ%2F0RkyYopitmowNPMHKmlw%2BbR03KuEsd6gFyuZNeMLryIIKRyXd9bihdRp76D3G%2BjTwFVpym%2FSjGzrZP0f1B41k2%2FrLi5nSzf3G6jVoQvYIV4TfgBZELAS4nGMmEEspEjzA3XhB59R5AKAEl79P7ZqAJnssEK0Q2Ab6P7VB4hUk8rChfA%2BYgfsBkZnHUMEQAx%2B9pR508IozPBsCeYwkRNCRNtHYxR%2FMlCCJjLZgwAzMXLNF3zxdUlrLMHqzmP89nPysBapTH0yiNJiudoJSBy6xuyh0CtOPmjDrfI4bFwBH7yKb3qxeCfVeG0o4cIODAF%2BFYxdTDvKm1DBvoGTbQLVVkUDZzqSSDqTCmkJzDBfawzxkQtKueFU5JtIWBPK7MEvHc6RhLWE2wxJ9k%2B5KpfJQLkSZzu%2FVZtylOSFO69ggFcD8N9XvWxaxnTSvBZvD5hGSoAs2oZcb%2BvlgKjMhRewII8nnACZcEwuIThRY3RjVZXGubySeUMbkIlzYXYgwDpNuUQT80%2B4NCs1uD4cnNXmxNvQXM%2B4MBWyjV%2B5KCX0QqqY12dVNZPJuVeVcvybtawSy%2BE8Sr6a1i3tjO5T2nODX9kukIcJTNSCqptz4iqF7WKA2cvJ86AhwrFyvPl%2FNGsVOWX4qw49LFy8o%2FSUliluAk5HLjqhJQCuoTmpal7poqFPFqXCVQurq00812MUzpxV1NDDPnlKEELBmaUbneGJo10Uy86aUQPXGQdQ89g1ahRy9dq60JPROCAMuu0qcKUTOuqy4SK1aJmkFXUdOuemJs59ag5pHhYEkDVhDLsguhNdS3tP64Lujo6qEz6ih0DK1d0Cldq6yLcOhCjiUIdS73CLnLkO9SoqQyYGUgpA%2FqgpD6mpqRry53BEJGLmoaLg0Yn3aemtLAzxgrQmwz6vtIZXlAM0c11QeM0qdBaspS35CHWFi2BAQxroDds6lpUFdqsv4kmFPp44ixC4hwQOQpRYjfxU9H%2FrxBDvJgfEG8z961gu4T6Qipqz9hKPTPmYfWybL%2FS2lNs0TTDAU7w2dMWBejd6lTnqbo2y6y38orfEgUPiyjiveZ7QLPCYKowginicIpIogn4wLMdmXG%2B0BPhfDUCs5baoNMtSNzCERZTb1kcKrc5Ns703ouuHHrVzu2VGWXzxgoy7GjEjOSQy45PiHpagnWGBaksgZnIwUl2IOOU0yWM%2FSOgxwcUGUd0%2FjauDIu8SoEzbCroBm3CzTDTzpOMWiSSUI8vxQ8xVcqzutkwTOqbQ1c8JFLkyb%2FFWYpCHz3hQImJ31Azj1FBMojazUkrt0SS%2FmeUQumUVNkYx9T7%2BsCvAmv1DWFSlatp2eDMgeUD7njKBuYXd1RMNu1o2AW7CgcdFxdU6hdKgpTExQYgqhLmcksqEiXNP0pP%2Fy5vKtmy%2BOf%2FehGXR%2F%2BVD4XkGT9o%2FmoiXS0%2B6pu9yHdc2%2F%2FO7rTf1VXMo1ZTSYtTVPu767uysXJrSX0o6v3ZHcPjuZnEnc%2FGnWmrt6ZjeByLw8PU4lYaz4Ra%2F0mXW5UPvhd2uVGIx%2B011EXyh%2F8bnQloB69zWzUt3gWVVAabDaFm%2Bpn0ka%2B0NINPJt1nbAVzd1%2F7Qmu7f3vI%2BPyfw%3D%3D%3C%2Fdiagram%3E%3C%2Fmxfile%3E)

Supporting documents:
- Business process diagram.
- Business process explanation.

**Location:** `docs/business_process/`


## 7. Database Design – Phase II

The database is designed to organise rainfall observations and support monitoring and reporting.

The project documentation includes database design materials such as field mapping and normalisation.

The database design considers the organisation of rainfall records, administrative areas, thresholds, alerts, users, and audit information.

**Supporting design documentation:** `docs/design/`

The Entity Relationship Diagram (ERD), data dictionary, and normalisation documentation should be maintained in this folder.

## 8. Oracle Database Implementation

The project uses Oracle Database with a dedicated Pluggable Database.

- **PDB Name:** `GROUPI_29764_DYLAN_RAINRISK_DB`
- **Main Schema:** `DYLAN_ADMIN`
- **Reporting Schema:** `RAINFALL_BI`

The PDB was verified through Oracle's `V$PDBS` view and showed `READ WRITE` status.

### Database Components

The project database supports the storage and organisation of rainfall information, reporting, and monitoring.

The implementation documentation covers database setup, PL/SQL logic, security, and testing.

SQL scripts are organised under:

- `database/`
- `plsql/`
- `queries/`
- `tests/`

## 9. PL/SQL Implementation

PL/SQL is used to support database operations and business logic.

The project documentation covers the following areas:

- Procedures and functions.
- Packages and reusable database logic.
- Cursors for processing records.
- Exception handling.
- Triggers and database auditing.
- Data validation and security controls.

The exact procedure, function, package, and trigger names should be taken from the SQL scripts in the repository.

## 10. Security and Auditing

Database security is an important part of the system.

The project addresses database access control and the protection of important data.

Security documentation covers:

- Database users and privileges.
- Access restrictions.
- Protection of sensitive database operations.
- Auditing of database activities.
- Handling of unauthorised operations.
- Protection against unsafe SQL input.

The reporting schema `RAINFALL_BI` is used for read-only dashboard access rather than granting the dashboard unrestricted access to the main schema.

## 11. Innovation – Power BI Dashboard

The project's innovation component is an interactive Power BI dashboard connected to the Oracle database.

- **Tool:** Microsoft Power BI
- **Database:** Oracle Database
- **Connection:** `localhost:1521/GROUPI_29764_DYLAN_RAINRISK_DB`
- **Reporting Schema:** `RAINFALL_BI`

The dashboard uses Oracle reporting views, including:

- `VW_RAINFALL_REPORTING`
- `VW_RAINFALL_SUMMARY`
- `VW_RAINFALL_PROTECTED`

### Dashboard Features

The dashboard contains ten visual elements:

1. Average Rainfall KPI.
2. Maximum Rainfall KPI.
3. Observation Count KPI.
4. Unique Rainfall Dates KPI.
5. Average Rainfall by Administrative Area.
6. Average Rainfall Trend Over Time.
7. Rainfall Date Range Slicer.
8. Administrative Area ID Slicer.
9. Average Rainfall by Date.
10. Average Rainfall by Administrative Area.

The dashboard allows users to explore rainfall information by date and administrative area.

Administrative Area IDs are used for identification because the dataset does not provide the corresponding district names in the fields used by the dashboard.

The dashboard is intended for analysis and reporting. The business rules remain within the Oracle database.

**Supporting files:** `innovation/`


## Data Pipeline Diagram

The diagram below illustrates the data flow of the Rwanda Rainfall Monitoring and Flood Risk Assessment System, from dataset collection to the Power BI dashboard.

The diagram was designed and created by me to explain the stages of the system.

![Rwanda Rainfall Data Pipeline](docs/pipeline/data_pipeline.png)

**Editable diagram:** [View the original diagram in draw.io]([PASTE_YOUR_FULL_DIAGRAM_LINK_HERE](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=classic&highlight=0000ff&edit=_blank&layers=1&nav=1&dark=auto#R5Vpbk6o4EP41Vu0+nCnA6zwiokOtIw54Znb3ZSpKRPYAsULwcn79JhAERB1n5MxhtMqy5EvTuXTn606bWl3xNnPHhbW6WhPkmiSwT12xHGBj4NEHH3i0sVeTpDGw4TeR/qCoY8XY39Lr5mlk9jsDf/H0BNWnH62QSWS1JTq9zQCD5eIRWdCliLWJVYhiuxMrtbYx0pQaMWDjpB8xBUznJx+QKHA0dCwY5AQJQi5xlnlwhnwfzkgOAxijdV5sjtx8r0s68QJgzoBbRF8ciyxitCO1U/wBOvYi6Vls3cctHkiE+UyCBbDQOgMV1zFZTYwQOdqcLrkCXTdjL95PTeq//93dNDH0yeXqOsHUVmf9dcvcztBfQ62JkPZNbMYaoVVY8rRXDgUoxDN4ShmXI9vEUkytyR8RJgtkIx+4aop2MQp9C7Ih0kF3U5khQksKihT8DxKy5V4IQoIotCCey1stOAehS4ZgCt0umP2wI40KchGmErErdV3WOgaW5fh21JUkNCjMfRdgG5IT8+J+tQJuyOd1ylUKmxAiDxK8pc8YuoA4q/xKA74b7J3cuSamMtzKJTnDcdOnJl0vHALNJYg8YU0JJm8OECzjLT93NsysXUp2bmKNmlTvKWq3L+/WPremLZe+2J3SHzaJJGIgTADxjr7Rkydspqb+3VDURISuRLj/2hTvI8ES+BkMeGzs/jRYZmSopj2xBC6My3JWhT5PdWmsgW+BWp0N3wCOPweRSTTfcmaAIBwwZyBsbuHUp37CtgF9GsIV4++TwzuEFed/xssm3+NsjC/9MXdESVAeNGNsMoNJJa3UodEdkNtHI6eBmMBNxkE/sBUX2QBR57y6TqPJDkv64Y9JyBQqt3lbJTJ5+0qZXBRvhMrbx21fCSqXMlSu6MOhqkw0fXSKzj/KwGfEhWx3PbT2XQQsZuKUoy1AQAAZN88xYln6Q2jbzAMloc+WTxL+UMznP+9ODbYqTLZPZY1m1ZxXbJeZlF5rVipKN8Jl4qfkpf2+pIofI7M6IzPdkJUhTUgFcyIPtNGgAlw2gd4SYRDZOKAJJvM6SUDziNvWRYZjhvAj48S6ZsiCu+RV1kZ9eTh8LU4vK/bbCbBxgAATjPdTv696LieVmcslPHF1BCjVb4UApWoSYJF9CgSVPSE27jLc8o6DbBbjKaNuDOSR9q+8lzQeOY8egUuj5UP630nVR0arYxv4bIsd5mq66SSBOieIEYV5reU5vhMQHDs0K7hC6slRW0bFEmIHWVHFwWe5LpoGEK+iokNwMout+lE+IfMs/ycY76dZff4vMwFOaPL6+L9xI/yfWLBq/P/OkmuzBP7fZdksEHRlU31D35dm/0M9mDSPh5HhcTgjIYYHKhW1vTz+iNpDeXuuXp2k/HrXVI3nM4PtW1p3ISfadNHwCZi6MBd2zq5nV/aQsR9kpKS9QrTSKTPKNK41yjRvJco0PiHK9BW102v+ylNGq4QoY6hj3ZhEVQ7hWVNfzPKiTGn/1I0xZJZKKT8M4oL0haz//PK6I/7MOlxO+0q5YzO/Pz7Kxj8lBqQSBzc29ImqTNTe5cO7NCz+rlNWvbMXAJO/IarDeMmIygmAzWsNgPe3EgCbnxAA1XtV6LcvDIAnjxztvQD4kVPGWR2N9RfVoH0djHfax0JmaeFR4XcP2dVE+qVjMHPhjuod9scIiVyS/YgD58qBa1YRm1NbMUHgbgMnqCL9nnH+ENvVP3/cn7Pf8hT5xu77FZvtZArXKaWmbT50ddnoxaria2nxN0W0kakNHiYlpqBfo9DRc4KlC6KwkVY3AN1KNKbxerYHNo4XejkRhmeK2TV2Czn0SVrpzmgj1O+sL1R3uG8Wtv3uMkfSTSu/7RufcbsjkjlyP5q/n7mJnr/4Hq1bfPc9buAvpHfk/wc=))

### Pipeline Stages

1. **Data Source:** Obtain rainfall information from the WFP dataset.
2. **Data Quality:** Review the dataset structure, fields, and quality.
3. **Oracle Database:** Store project data in the Oracle PDB.
4. **Data Processing:** Validate and organise rainfall observations.
5. **PL/SQL Processing:** Apply database business logic.
6. **Security and Auditing:** Control database access and monitor activities.
7. **Innovation:** Connect Power BI to Oracle reporting views.
8. **Final Results:** Display rainfall summaries, trends, and comparisons.

### Data Pipeline Diagram

The following diagram illustrates the complete flow of data through the system.

![Rwanda Rainfall Data Pipeline](docs/pipeline/data_pipeline1.png)

**Pipeline documentation:** `docs/pipeline/`


## 13. Challenges Encountered

Some of the main challenges addressed during the project include:

- Organising a large rainfall dataset.
- Understanding the structure of the source data.
- Designing a suitable relational database.
- Configuring Oracle PDB access and database users.
- Connecting Power BI to Oracle Database.
- Selecting appropriate fields for geographical comparisons.
- Presenting rainfall information clearly through dashboard visuals.

## 14. Future Improvements

Possible future improvements include:

1. Adding more recent rainfall observations.
2. Integrating additional environmental and geographical datasets.
3. Using official district names instead of administrative identifiers.
4. Improving rainfall threshold configuration.
5. Developing more advanced flood-risk analysis.
6. Introducing automated data updates.
7. Adding validated historical flood incident information.

## 15. Repository Structure

The project repository is organised into the following main directories:

```text
dylan_29764_rainfallRisk/
│
├── README.md
├── data/
│   ├── raw/
│   └── dataset_card.md
│
├── database/
│   └── setup/
│
├── docs/
│   ├── research/
│   ├── proposal/
│   ├── business_process/
│   ├── design/
│   ├── pipeline/
│   ├── presentation/
│   └── phase6_report.pdf
│
├── plsql/
│   ├── procedures/
│   ├── functions/
│   ├── packages/
│   ├── analytics/
│   └── triggers/
│
├── queries/
├── tests/
├── trace/
├── innovation/
└── screenshots/
```

## 16. How to Run the Project

The general setup and execution process is:

1. Install and configure Oracle Database.
2. Create and open the project PDB.
3. Create the required database users and schemas.
4. Execute the database setup scripts.
5. Load the rainfall dataset.
6. Execute the required PL/SQL scripts.
7. Run the database verification and testing scripts.
8. Configure the Power BI Oracle connection.
9. Open the dashboard and explore the rainfall information.

Refer to the SQL scripts under `database/`, `plsql/`, and `tests/` for the actual execution order and commands.

## 17. Testing and Evidence

Testing and implementation evidence are maintained in the repository.

Relevant folders include:

- `tests/` – Database testing scripts and results.
- `screenshots/` – Screenshots showing project implementation.
- `trace/` – SQL performance trace documentation.
- `docs/` – Project reports and supporting documentation.

## 18. References

World Food Programme. (n.d.). *Rwanda: Rainfall Indicators at Subnational Level*. Humanitarian Data Exchange. https://data.humdata.org/

Climate Hazards Center. (n.d.). *CHIRPS: Climate Hazards Group InfraRed Precipitation with Station data*. University of California, Santa Barbara. https://www.chc.ucsb.edu/data/chirps

Electricsheepafrica. (n.d.). *Africa Rwanda Rainfall Subnational Dataset*. Hugging Face. https://huggingface.co/datasets/electricsheepafrica/africa-rwa-rainfall-subnational

Oracle. (n.d.). *Oracle Database Documentation*. https://docs.oracle.com/en/database/

Microsoft. (n.d.). *Power BI Documentation*. https://learn.microsoft.com/en-us/power-bi/

## 19. Conclusion

The Rwanda Rainfall Monitoring and Flood Risk Assessment System demonstrates the use of Oracle Database, PL/SQL, and Power BI to organise and analyse rainfall information.

The project combines structured database storage, database processing, access control, and interactive reporting to support rainfall monitoring.

It provides a foundation for further development of rainfall analytics and flood-risk-related information systems in Rwanda.
