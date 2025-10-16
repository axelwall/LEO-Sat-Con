#############################################
# Final Project: Build Database in SQLite
# Author: Axel Wall
# Date: 2025-10-16
#############################################

# Load packages ####
library(RSQLite)
library(DBI)

# Connect to database ####
forest_db <- dbConnect(drv = SQLite(),
                       "final_project_database.sqlite")

# Drop tables if they already exist ####
dbExecute(conn = forest_db,
          statement = "DROP TABLE IF EXISTS Connection_Measurements;")
dbExecute(conn = forest_db,
          statement = "DROP TABLE IF EXISTS Plot;")

# Create Plot table ####
dbExecute(conn = forest_db,
          statement = "
          CREATE TABLE Plot (
            Plot_id INTEGER PRIMARY KEY NOT NULL UNIQUE,
            Transect VARCHAR(10) NOT NULL,
            Distance REAL NOT NULL,
            Stand_Density_Index REAL NOT NULL,
            Rumple_Index REAL NOT NULL,
            Leaf_Area_Index REAL NOT NULL,
            Vegetation_Cover REAL NOT NULL
          );
          ")

# Create Connection_Measurements table ####
dbExecute(conn = forest_db,
          statement = "
          CREATE TABLE Connection_Measurements (
            Connection_id INTEGER PRIMARY KEY NOT NULL UNIQUE,
            Plot_id INTEGER NOT NULL,
            Connection_time TEXT NOT NULL,
            Upload_Speed REAL NOT NULL,
            Download_Speed REAL NOT NULL,
            Jitter REAL NOT NULL,
            Latency REAL NOT NULL,
            FOREIGN KEY (Plot_id) REFERENCES Plot(Plot_id)
          );
          ")

# Check table structure ####
dbGetQuery(conn = forest_db,
           statement = "PRAGMA table_info(Plot);")

dbGetQuery(conn = forest_db,
           statement = "PRAGMA table_info(Connection_Measurements);")

# List tables in the database ####
dbListTables(forest_db)

# Disconnect ####
dbDisconnect(forest_db)
