PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Generate a random secret number between 1 and 1000
SECRET_NUMBER=$((RANDOM % 1000 + 1))
NUMBER_OF_GUESSES=0

# Prompt for and read username
echo "Enter your username:"
read USERNAME

# Trim whitespace from username (optional, but safer)
USERNAME=$(echo "$USERNAME" | xargs)

# Check if username already exists in the database
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")

# Handle new vs returning users
if [[ -z $USER_ID ]]; then
  # New user - insert into database and greet
  $PSQL "INSERT INTO users(username) VALUES('$USERNAME')" > /dev/null
  # Get the newly created user_id
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  # Returning user - display previous stats
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id = $USER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id = $USER_ID")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Start guessing game loop
echo "Guess the secret number between 1 and 1000:"

while true; do
  read GUESS
  
  # Validate that input is a non-empty integer
  if ! [[ "$GUESS" =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi
  
  # Increment guess counter
  NUMBER_OF_GUESSES=$((NUMBER_OF_GUESSES + 1))
  
  # Check if guess matches the secret number
  if [[ $GUESS -eq $SECRET_NUMBER ]]; then
    # Game won - display result and save to database
    echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    $PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $NUMBER_OF_GUESSES)" > /dev/null
    break
  elif [[ $GUESS -lt $SECRET_NUMBER ]]; then
    # Guess is too low
    echo "It's higher than that, guess again:"
  else
    # Guess is too high
    echo "It's lower than that, guess again:"
  fi
done
