#!/opt/homebrew/bin/bash

choices=("Rock" "Paper" "Scissors")


echo '==============================='
echo '      🪨📄✂️ BASH BATTLE! ✂️📄🪨'
echo '==============================='
echo 'Welcome, challenger!'
echo ''

player_score=0
computer_score=0
tie_score=0

while true; do

    echo 'Select:'
    printf "%s\n" '1) Rock' '2) Paper' '3) Scissors' '4) Quit'
    read -r -p 'Your choice: ' player_input

    player_input=${player_input,,}

    case $player_input in
        1 | rock)
            player_index=0
            ;;
        2 | paper)
            player_index=1
            ;;
        3 | scissors)
            player_index=2
            ;; 
        4 | q)
            break
            ;;
        *)
            echo "Not a valid choice. Enter 1, 2, 3, or Q."
            continue
            ;;
    esac

    computer_index=$((RANDOM % 3))

    printf 'Player Choice: %s\n' "${choices[player_index]}"
    printf 'Computer Choice: %s\n' "${choices[computer_index]}"

    # Player Wins
    if (( (player_index == 0 && computer_index == 2) || \
        (player_index == 1 && computer_index == 0) || \
        (player_index == 2 && computer_index == 1) )); then
        echo 'Player Wins!'
        player_score=$(( player_score + 1 ))
    # Tie
    elif ((player_index == computer_index)); then
        echo 'Tie!'
        tie_score=$(( tie_score + 1 ))
    # Computer Wins
    else
        echo 'Computer Wins!'
        computer_score=$(( computer_score + 1 ))
    fi
done

echo "Game is finished!"

printf "Player Score: %s\nComputer Score: %s\nTies: %s\n" \
    "$player_score" "$computer_score" "$tie_score"

if [[ player_score -gt computer_score ]]; then
    echo "🏆 You won overall!!!"
elif [[ computer_score -gt player_score ]]; then
    echo "🤖 Computer won overall :(... play again?"
else
    echo "🤝🏼 Tie!"
fi