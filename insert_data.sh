#!/bin/bash

if [[ $1 == "test" ]]
then
  DB_USER=postgres
  DB_NAME=worldcuptest
else
  DB_USER=freecodecamp
  DB_NAME=worldcup
fi

cd "$(dirname "$0")" || exit 1

PSQL="psql --username=$DB_USER --dbname=$DB_NAME -v ON_ERROR_STOP=1"

$PSQL <<'SQL'
BEGIN;

TRUNCATE TABLE games, teams RESTART IDENTITY CASCADE;

CREATE TEMP TABLE games_raw (
    year INT,
    round VARCHAR(30),
    winner VARCHAR(60),
    opponent VARCHAR(60),
    winner_goals INT,
    opponent_goals INT
);

\copy games_raw FROM 'games.csv' WITH (FORMAT csv, HEADER true)

INSERT INTO teams(name)
SELECT winner FROM games_raw
UNION
SELECT opponent FROM games_raw;

INSERT INTO games (
    year, round, winner_id, opponent_id,
    winner_goals, opponent_goals
)
SELECT
    g.year,
    g.round,
    w.team_id,
    o.team_id,
    g.winner_goals,
    g.opponent_goals
FROM games_raw g
JOIN teams w ON w.name = g.winner
JOIN teams o ON o.name = g.opponent;

COMMIT;
SQL
