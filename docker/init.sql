-- 1. Create the Games table
CREATE TABLE IF NOT EXISTS games (
    game_id VARCHAR(50) PRIMARY KEY,
    game_date DATE NOT NULL,
    home_team VARCHAR(50),
    away_team VARCHAR(50),
    home_score INT,
    away_score INT,
    winner VARCHAR(50)
);

-- 2. Create the Stats table
CREATE TABLE IF NOT EXISTS game_stats (
    stat_id SERIAL PRIMARY KEY,
    game_id VARCHAR(50) REFERENCES games(game_id),
    team_name VARCHAR(50),
    field_goal_pct DECIMAL(5, 2),
    turnovers INT,
    rebounds INT
);