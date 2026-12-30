CREATE TABLE CONFIGURATION.OBJECTS_CONFIGURATION_TABLE
(
    ID INT,
    OBJECT_NAME VARCHAR(255),
    SOURCE_SCHEMA VARCHAR(255),
    INCREMENTAL_COLUMN VARCHAR(255),
    FOLDER_PATH VARCHAR(255),
    FILE_NAME VARCHAR(255),
    IS_RUN INT,
    IS_FULL_LOAD INT,
    LAST_SUCCESSFUL_RUN DATETIME2(6),
    ADDED_BY VARCHAR(100),
    ADDED_ON DATETIME2(6)
);


Insert into CONFIGURATION.OBJECTS_CONFIGURATION_TABLE values
(1,'Account','dbo','SystemModstamp','Files/Raw/in/Account','Account',1,1,current_timestamp,'System',current_timestamp),
(2,'Equipment','dbo','SystemModstamp','Files/Raw/in/Equipment','Equipment',1,1,current_timestamp,'System',current_timestamp)



