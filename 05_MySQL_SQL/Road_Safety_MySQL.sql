# ROAD SAFETY ANALYTICS PROJECT - UK 2024

# 1. DATABASE CREATION

CREATE DATABASE IF NOT EXISTS road_safety_analytics;

USE road_safety_analytics;

SELECT DATABASE();


# 2. TABLE CREATION

# 2.1 COLLISIONS TABLE

CREATE TABLE IF NOT EXISTS Collisions (
    collision_index VARCHAR(255) PRIMARY KEY,
    collision_year VARCHAR(255),
    collision_ref_no VARCHAR(255),
    location_easting_osgr VARCHAR(255),
    location_northing_osgr VARCHAR(255),
    longitude VARCHAR(255),
    latitude VARCHAR(255),
    police_force VARCHAR(255),
    collision_severity VARCHAR(255),
    number_of_vehicles VARCHAR(255),
    number_of_casualties VARCHAR(255),
    date VARCHAR(255),
    day_of_week VARCHAR(255),
    time VARCHAR(255),
    local_authority_ons_district VARCHAR(255),
    local_authority_highway VARCHAR(255),
    local_authority_highway_current VARCHAR(255),
    first_road_class VARCHAR(255),
    first_road_number VARCHAR(255),
    road_type VARCHAR(255),
    speed_limit VARCHAR(255),
    junction_detail_historic VARCHAR(255),
    junction_detail VARCHAR(255),
    junction_control VARCHAR(255),
    second_road_class VARCHAR(255),
    second_road_number VARCHAR(255),
    pedestrian_crossing_human_control_historic VARCHAR(255),
    pedestrian_crossing_physical_facilities_historic VARCHAR(255),
    pedestrian_crossing VARCHAR(255),
    light_conditions VARCHAR(255),
    weather_conditions VARCHAR(255),
    road_surface_conditions VARCHAR(255),
    special_conditions_at_site VARCHAR(255),
    carriageway_hazards_historic VARCHAR(255),
    carriageway_hazards VARCHAR(255),
    urban_or_rural_area VARCHAR(255),
    did_police_officer_attend_scene_of_accident VARCHAR(255),
    trunk_road_flag VARCHAR(255),
    lsoa_of_accident_location VARCHAR(255),
    enhanced_severity_collision VARCHAR(255),
    collision_injury_based VARCHAR(255),
    collision_adjusted_severity_serious VARCHAR(255),
    collision_adjusted_severity_slight VARCHAR(255),
    day_name VARCHAR(255),
    severity_name VARCHAR(255),
    road_type_name VARCHAR(255),
    weather_condition_name VARCHAR(255),
    road_surface_condition_name VARCHAR(255),
    area_type_name VARCHAR(255)
);


# 2.2 VEHICLES TABLE

CREATE TABLE IF NOT EXISTS Vehicles (
    collision_index VARCHAR(255),
    collision_year VARCHAR(255),
    collision_ref_no VARCHAR(255),
    vehicle_reference VARCHAR(255),
    vehicle_type VARCHAR(255),
    vehicle_left_hand_drive VARCHAR(255),
    generic_make_model VARCHAR(255),
    escooter_flag VARCHAR(255),
    towing_and_articulation VARCHAR(255),
    vehicle_manoeuvre_historic VARCHAR(255),
    vehicle_manoeuvre VARCHAR(255),
    vehicle_direction_from VARCHAR(255),
    vehicle_direction_to VARCHAR(255),
    vehicle_location_restricted_lane_historic VARCHAR(255),
    vehicle_location_restricted_lane VARCHAR(255),
    junction_location VARCHAR(255),
    skidding_and_overturning VARCHAR(255),
    hit_object_in_carriageway VARCHAR(255),
    vehicle_leaving_carriageway VARCHAR(255),
    hit_object_off_carriageway VARCHAR(255),
    first_point_of_impact VARCHAR(255),
    journey_purpose_of_driver_historic VARCHAR(255),
    journey_purpose_of_driver VARCHAR(255),
    sex_of_driver VARCHAR(255),
    age_of_driver VARCHAR(255),
    age_band_of_driver VARCHAR(255),
    engine_capacity_cc VARCHAR(255),
    propulsion_code VARCHAR(255),
    age_of_vehicle VARCHAR(255),
    driver_imd_decile VARCHAR(255),
    lsoa_of_driver VARCHAR(255),
    driver_distance_banding VARCHAR(255),
    vehicle_type_name VARCHAR(255),
    driver_age_group_name VARCHAR(255),
    driver_gender_name VARCHAR(255),
    vehicle_age_group VARCHAR(255),
    vehicle_manoeuvre_name VARCHAR(255),
    skidding_overturning_name VARCHAR(255),
    object_hit_in_carriageway_name VARCHAR(255),
    object_hit_off_carriageway_name VARCHAR(255),

    PRIMARY KEY (collision_index, vehicle_reference)
);


# 2.3 CASUALTIES TABLE

CREATE TABLE IF NOT EXISTS Casualties (
    collision_index VARCHAR(255),
    collision_year VARCHAR(255),
    collision_ref_no VARCHAR(255),
    vehicle_reference VARCHAR(255),
    casualty_reference VARCHAR(255),
    casualty_class VARCHAR(255),
    casualty_severity VARCHAR(255),
    pedestrian_location VARCHAR(255),
    pedestrian_movement VARCHAR(255),
    casualty_type VARCHAR(255),
    casualty_injury_based VARCHAR(255),
    casualty_adjusted_severity_serious VARCHAR(255),
    casualty_adjusted_severity_slight VARCHAR(255),
    escooter_flag VARCHAR(255),
    sex_of_casualty VARCHAR(255),
    age_of_casualty VARCHAR(255),
    age_band_of_casualty VARCHAR(255),
    car_passenger VARCHAR(255),
    bus_or_coach_passenger VARCHAR(255),
    pedestrian_road_maintenance_worker VARCHAR(255),
    casualty_imd_decile VARCHAR(255),
    lsoa_of_casualty1 VARCHAR(255),
    enhanced_casualty_severity VARCHAR(255),
    casualty_distance_banding VARCHAR(255),
    casualty_severity_name VARCHAR(255),
    casualty_age_group_name VARCHAR(255),
    casualty_gender_name VARCHAR(255),
    road_user_group_name VARCHAR(255)
);


# 3. CSV DATA IMPORT

# 3.1 IMPORT COLLISIONS DATA

LOAD DATA LOCAL INFILE
'C:/Users/saith/OneDrive/Desktop/Major Project/Collisions.csv'
INTO TABLE Collisions
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


# 3.2 IMPORT VEHICLES DATA

LOAD DATA LOCAL INFILE
'C:/Users/saith/OneDrive/Desktop/Major Project/Vehicles.csv'
INTO TABLE Vehicles
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

# 3.3 IMPORT CASUALTIES DATA

LOAD DATA LOCAL INFILE
'C:/Users/saith/OneDrive/Desktop/Major Project/Casualties.csv'
INTO TABLE Casualties
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


# 4. DATA VALIDATION

# 4.1 CHECK TOTAL RECORDS IN EACH TABLE

SELECT COUNT(*) FROM Collisions;

SELECT COUNT(*) FROM Vehicles;

SELECT COUNT(*) FROM Casualties;


# 4.2 VIEW SAMPLE RECORDS

SELECT * FROM Collisions LIMIT 5;

SELECT * FROM Vehicles LIMIT 5;

SELECT * FROM Casualties LIMIT 5;

# 4.3 COMBINED DATASET RECORD COUNT

SELECT 'Collisions' AS Dataset, COUNT(*) AS Total_Records
FROM Collisions
UNION ALL
SELECT 'Vehicles', COUNT(*) FROM Vehicles
UNION ALL
SELECT 'Casualties', COUNT(*) FROM Casualties;

# 5. SQL BUSINESS QUESTION ANALYSIS

# BUSINESS QUESTION 1:
# MONTHLY COLLISION ANALYSIS

SELECT
    MONTH(STR_TO_DATE(`date`, '%d-%m-%Y')) AS month_number,
    MONTHNAME(STR_TO_DATE(`date`, '%d-%m-%Y')) AS month_name,
    COUNT(*) AS total_collisions
FROM Collisions
GROUP BY month_number, month_name
ORDER BY month_number;

# BUSINESS QUESTION 2
# COLLISION ANALYSIS BY DAY OF THE WEEK

SELECT
    day_name,
    COUNT(*) AS total_collisions
FROM Collisions
GROUP BY day_name
ORDER BY total_collisions DESC;

# BUSINESS QUESTION 3:
# What is the distribution of collisions by severity?

SELECT
    severity_name,
    COUNT(*) AS total_collisions
FROM Collisions
GROUP BY severity_name
ORDER BY total_collisions DESC;

# BUSINESS QUESTION 4
# URBAN AND RURAL COLLISION ANALYSIS

SELECT
    area_type_name,
    COUNT(*) AS total_collisions
FROM Collisions
GROUP BY area_type_name
ORDER BY total_collisions DESC;

# BUSINESS QUESTION 5
# COLLISION ANALYSIS BY WEATHER CONDITIONS

SELECT
    weather_condition_name,
    COUNT(*) AS total_collisions
FROM Collisions
GROUP BY weather_condition_name
ORDER BY total_collisions DESC;

# COLLISION ANALYSIS BY ROAD SURFACE CONDITIONS

SELECT
    road_surface_condition_name,
    COUNT(*) AS total_collisions
FROM Collisions
GROUP BY road_surface_condition_name
ORDER BY total_collisions DESC;

# BUSINESS QUESTION 6
# COLLISION ANALYSIS BY VEHICLE TYPE

SELECT
    vehicle_type_name,
    COUNT(*) AS total_vehicles
FROM Vehicles
GROUP BY vehicle_type_name
ORDER BY total_vehicles DESC;

# BUSINESS QUESTION 7
# VEHICLE INVOLVEMENT BY DRIVER AGE GROUP

SELECT
    driver_age_group_name,
    COUNT(*) AS total_vehicles
FROM Vehicles
GROUP BY driver_age_group_name
ORDER BY total_vehicles DESC;

# BUSINESS QUESTION 8
# CASUALTY DISTRIBUTION BY AGE GROUP

SELECT
    casualty_age_group_name,
    COUNT(*) AS total_casualties
FROM Casualties
GROUP BY casualty_age_group_name
ORDER BY total_casualties DESC;

# BUSINESS QUESTION 9
# CASUALTY DISTRIBUTION BY SEVERITY

SELECT
    casualty_severity_name,
    COUNT(*) AS total_casualties
FROM Casualties
GROUP BY casualty_severity_name
ORDER BY total_casualties DESC;

describe casualties;

# BUSINESS QUESTION 10
# CASUALTY DISTRIBUTION BY ROAD USER GROUP

SELECT
    road_user_group_name,
    COUNT(*) AS total_casualties
FROM Casualties
GROUP BY road_user_group_name
ORDER BY total_casualties DESC;