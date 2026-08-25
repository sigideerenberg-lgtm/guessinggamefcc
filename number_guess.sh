#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME
# get games_played 
GAMES_PLAYED=$($PSQL "SELECT COUNT(game_id) FROM stats WHERE username = '$USERNAME'")
# get best_game
BEST_GAME=$($PSQL "SELECT MIN(guess_count) FROM stats WHERE username = '$USERNAME'")

# if [[ -z games_played ]] then echo "Welcome $username ...."
if [[ $GAMES_PLAYED = 0 ]]
then 
echo "Welcome, $USERNAME! It looks like this is your first time here."
else  
echo Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses.
fi 

SECRET_NUMBER=$(( 1 + RANDOM % 1000 ))

GUESS_COUNT=0

echo "Guess the secret number between 1 and 1000:"
while true 
do 
read GUESS
((GUESS_COUNT++))

  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
  echo "That is not an integer, guess again:"
  elif [[ $GUESS -lt $SECRET_NUMBER ]]
  then 
  echo "It's higher than that, guess again:"
  elif [[ $GUESS -gt $SECRET_NUMBER ]]
  then
  echo "It's lower than that, guess again:"
  elif [[ $GUESS = $SECRET_NUMBER ]]
  then
  break 
  fi
done 

INSERT_STATS=$($PSQL "INSERT INTO stats(username, guess_count) VALUES('$USERNAME', $GUESS_COUNT)")

echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"
