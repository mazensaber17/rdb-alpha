[1mdiff --git a/queries.sh b/queries.sh[m
[1mindex e5a5dad..029b283 100644[m
[1m--- a/queries.sh[m
[1m+++ b/queries.sh[m
[36m@@ -1,6 +1,6 @@[m
 #! /bin/bash[m
 [m
[31m-PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"[m
[32m+[m[32mPSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"[m
 [m
 # Do not change code above this line. Use the PSQL variable above to query your database.[m
 [m
[36m@@ -8,34 +8,34 @@[m [mecho -e "\nTotal number of goals in all games from winning teams:"[m
 echo "$($PSQL "SELECT SUM(winner_goals) FROM games")"[m
 [m
 echo -e "\nTotal number of goals in all games from both teams combined:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games")"[m
 [m
 echo -e "\nAverage number of goals in all games from the winning teams:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT AVG(winner_goals) FROM games")"[m
 [m
 echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT ROUND(AVG(winner_goals), 2) FROM games")"[m
 [m
 echo -e "\nAverage number of goals in all games from both teams:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games")"[m
 [m
 echo -e "\nMost goals scored in a single game by one team:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT MAX(GREATEST(winner_goals, opponent_goals)) FROM games")"[m
 [m
 echo -e "\nNumber of games where the winning team scored more than two goals:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2")"[m
 [m
 echo -e "\nWinner of the 2018 tournament team name:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT name FROM teams INNER JOIN games ON teams.team_id = games.winner_id WHERE year = 2018 AND round = 'Final'")"[m
 [m
 echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT DISTINCT name FROM teams INNER JOIN games ON teams.team_id = games.winner_id OR teams.team_id = games.opponent_id WHERE year = 2014 AND round = 'Eighth-Final' ORDER BY name")"[m
 [m
 echo -e "\nList of unique winning team names in the whole data set:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT DISTINCT name FROM teams INNER JOIN games ON teams.team_id = games.winner_id ORDER BY name")"[m
 [m
 echo -e "\nYear and team name of all the champions:"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT year, name FROM games INNER JOIN teams ON games.winner_id = teams.team_id WHERE round = 'Final' ORDER BY year")"[m
 [m
 echo -e "\nList of teams that start with 'Co':"[m
[31m-echo[m
[32m+[m[32mecho "$($PSQL "SELECT name FROM teams WHERE name LIKE 'Co%' ORDER BY name")"[m
