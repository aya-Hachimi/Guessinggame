
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

total_files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    echo -n "Your guess: "
    read -r guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number!"
    elif [ "$guess" -lt "$total_files" ]; then
        echo "Too low! Try again."
    elif [ "$guess" -gt "$total_files" ]; then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done