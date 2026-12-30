CREATE TABLE CONFIGURATION.[pipeline_run_status]
(
    [id] INT NULL,
    [pipeline_name] VARCHAR(200) NULL,
    [is_last_run_completed] INT NULL,
    [added_by] VARCHAR(100) NULL,
    [added_on] DATETIME2(6) NULL
);

insert into CONFIGURATION.[pipeline_run_status] values(1,'file_data_master_pl',1,'System',CURRENT_TIMESTAMP)