#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -q -c"

SECRET_NUMBER=$((RANDOM % 1000 + 1))
TRIES=1

echo "Enter your username:"
read USERNAME


CHECK_USER=$($PSQL "SELECT username FROM user_base WHERE username='$USERNAME';")
if [[ -z $CHECK_USER ]]
then 
echo "Welcome, $USERNAME! It looks like this is your first time here."
  
$PSQL "INSERT INTO user_base(username) VALUES('$USERNAME');"



else
IFS='|' read GAMES_PLAYED BEST_GAME <<< "$($PSQL "SELECT games_played, best_game FROM user_base WHERE username='$USERNAME';")"
echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

echo -e "\nGuess the secret number between 1 and 1000:"
read GUESS
 while [[ $GUESS != $SECRET_NUMBER ]]
 do
 if [[ $GUESS =~ ^[0-9]+$ ]]
 then
  if [[ $GUESS -gt $SECRET_NUMBER ]]
  then
  echo "It's lower than that, guess again:"
  read GUESS
  ((TRIES++))

  elif [[ $GUESS -lt $SECRET_NUMBER ]]
  then
  echo "It's higher than that, guess again:"
  read GUESS
  ((TRIES++))
  fi

 else
 echo "That is not an integer, guess again:"
 read GUESS
 ((TRIES++))
 fi
 done

if [[ -z $BEST_GAME || $TRIES -lt $BEST_GAME ]]
 then
 $PSQL "UPDATE user_base
SET games_played = $GAMES_PLAYED + 1, best_game = $TRIES
WHERE username = '$USERNAME';"

else
 $PSQL "UPDATE user_base
SET games_played = $GAMES_PLAYED + 1
WHERE username = '$USERNAME';"

fi

echo -e "You guessed it in $TRIES tries. The secret number was $SECRET_NUMBER. Nice job!"