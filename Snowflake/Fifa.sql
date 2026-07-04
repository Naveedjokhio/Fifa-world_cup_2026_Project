DROP STAGE IF EXISTS my_s3_stage;
DROP FILE FORMAT IF EXISTS my_csv_format;
DROP FILE FORMAT IF EXISTS my_csv_format_header;
DROP TABLE IF EXISTS raw_yellow_taxi;

USE WAREHOUSE naj_taxi_wh;
USE DATABASE naj_taxi_db;
USE SCHEMA raw_data;


CREATE OR REPLACE FILE FORMAT wc_parquet_format
  TYPE = 'PARQUET';

CREATE OR REPLACE STAGE wc_silver_stage
  URL = 's3://naveedjokhio-datalake/silver/worldcup2026/'
  CREDENTIALS = (AWS_KEY_ID = '<YOUR_AWS_KEY_ID>' AWS_SECRET_KEY = '<YOUR_AWS_SECRET_KEY>')
  FILE_FORMAT = wc_parquet_format;


  LIST @wc_silver_stage;



  CREATE OR REPLACE TABLE wc_matches
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(
      INFER_SCHEMA(
        LOCATION => '@wc_silver_stage/matches.parquet',
        FILE_FORMAT => 'wc_parquet_format'
      )
    )
  );

COPY INTO wc_matches
  FROM @wc_silver_stage/matches.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

SELECT * FROM wc_matches LIMIT 20;



CREATE OR REPLACE TABLE wc_player_stats
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/player_stats.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_player_stats
  FROM @wc_silver_stage/player_stats.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

  select * from wc_player_stats limit 20;


  CREATE OR REPLACE TABLE wc_teams
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/teams.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_teams
  FROM @wc_silver_stage/teams.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

  select * from wc_teams limit 20;


  CREATE OR REPLACE TABLE wc_matches_detailed
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/matches_detailed.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_matches_detailed
  FROM @wc_silver_stage/matches_detailed.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

  select * from wc_matches_detailed limit 20;

  CREATE OR REPLACE TABLE wc_match_events
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/match_events.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_match_events
  FROM @wc_silver_stage/match_events.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

  
  select * from wc_match_events limit 20;


  CREATE OR REPLACE TABLE wc_match_lineups
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/match_lineups.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_match_lineups
  FROM @wc_silver_stage/match_lineups.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

  
  select * from wc_match_lineups limit 20;


  CREATE OR REPLACE TABLE wc_match_team_stats
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/match_team_stats.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_match_team_stats
  FROM @wc_silver_stage/match_team_stats.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;


  
  select * from wc_match_team_stats limit 20;


  CREATE OR REPLACE TABLE wc_referees
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/referees.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_referees
  FROM @wc_silver_stage/referees.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;



  select * from wc_referees limit 20;


CREATE OR REPLACE TABLE wc_squads_and_players
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/squads_and_players.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_squads_and_players
  FROM @wc_silver_stage/squads_and_players.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

  
  select * from wc_squads_and_players limit 20;


  CREATE OR REPLACE TABLE wc_tournament_stages
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/tournament_stages.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_tournament_stages
  FROM @wc_silver_stage/tournament_stages.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;


  
  select * from wc_tournament_stages limit 20;




  CREATE OR REPLACE TABLE wc_venues
  USING TEMPLATE (
    SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
    FROM TABLE(INFER_SCHEMA(LOCATION => '@wc_silver_stage/venues.parquet', FILE_FORMAT => 'wc_parquet_format'))
  );

COPY INTO wc_venues
  FROM @wc_silver_stage/venues.parquet
  FILE_FORMAT = (FORMAT_NAME = wc_parquet_format)
  MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

  
  select * from wc_venues limit 20;


  SHOW TABLES LIKE 'wc_%';





  SHOW TABLES LIKE 'WC_MATCHES' IN SCHEMA NAJ_TAXI_DB.RAW_DATA;


  DESC TABLE NAJ_TAXI_DB.RAW_DATA.WC_MATCHES;


SELECT table_name, column_name, data_type
FROM NAJ_TAXI_DB.INFORMATION_SCHEMA.COLUMNS
WHERE table_schema = 'RAW_DATA' AND table_name LIKE 'WC_%'
ORDER BY table_name, ordinal_position;

USE WAREHOUSE naj_taxi_wh;
USE DATABASE naj_taxi_db;
USE SCHEMA raw_data;


SELECT COUNT(*) FROM raw_data.wc_matches;
SELECT * FROM raw_data.mart_team_performance ORDER BY points DESC LIMIT 10;



SELECT * FROM mart_full_dataset;