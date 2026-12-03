#!/usr/bin/env bash

# Bash Battle: Rock, Paper, Scissors
# Run with: ./rps.sh

# The choices are stored in an array so a random number can select one.
choices=("Rock" "Paper" "Scissors")
emojis=("🪨" "📄" "✂️")
player_score=0
computer_score=0
tie_score=0

echo '==============================='
echo '      🪨📄✂️ BASH BATTLE! ✂️📄🪨'
echo '==============================='
echo 'Welcome, challenger!'
echo ''

# Keep playing until the user chooses Q/q.
while true; do
    echo 'Select:'
    printf '%s\n' '1) Rock' '2) Paper' '3) Scissors' 'Q) Quit'
    read -r -p 'Your choice: ' player_input

    # Normalize input so uppercase and lowercase choices both work.
    player_input=${player_input,,}

    # case handles quitting and rejects anything outside the listed choices.
    case $player_input in
        1|rock)
            player_index=0
            ;;
        2|paper)
            player_index=1
            ;;
        3|scissors)
            player_index=2
            ;;
        q)
            break
            ;;
        *)
            printf '%s\n\n' 'That is not a valid choice. Enter 1, 2, 3, or Q.'
            continue
            ;;
    esac

    # RANDOM is a Bash variable; modulo 3 gives an index from 0 through 2.
    computer_index=$((RANDOM % 3))
    
    # Convert choice indices to string representations
    player_choice=${choices[player_index]}
    computer_choice=${choices[computer_index]}
    player_emoji=${emojis[player_index]}
    computer_emoji=${emojis[computer_index]}

    printf '\nYou chose: %s\n' "$player_choice"
    printf 'Computer chose: %s\n\n' "$computer_choice"

    # Compare choices. Equal indexes are a tie; the remaining cases use
    # the standard Rock-Paper-Scissors rules.
    
    # Player Wins
    if (( (player_index == 0 && computer_index == 2) || \
            (player_index == 1 && computer_index == 0) || \
            (player_index == 2 && computer_index == 1) )); then
        printf '✅ %s BEATS %s!\n' "${player_choice^^} $player_emoji" "${computer_choice^^} $computer_emoji"
        echo '🏆 YOU WIN!'
        player_score=$((player_score + 1))
    # Tie
    elif (( player_index == computer_index )); then
        printf '%s TIES %s!\n' "${computer_choice^^} $computer_emoji" "${player_choice^^} $player_emoji"
        echo "🤝 It's a tie!"
        tie_score=$((tie_score + 1))
    # Computer Wins
    else
        printf '❌ %s BEATS %s!\n' "${computer_choice^^} $computer_emoji" "${player_choice^^} $player_emoji"
        echo '🤖 The computer wins this round!'
        computer_score=$((computer_score + 1))
    fi

    printf '\nScore:\nYou: %d\nComputer: %d\nTie: %d\n\n' "$player_score" "$computer_score" "$tie_score"
done

# Announce final score
echo '================================'
echo '           FINAL SCORE'
echo '================================'
printf 'You: %d\nComputer: %d\nTies: %d\n' "$player_score" "$computer_score" "$tie_score"

# Announce who won overall
if (( player_score > computer_score )); then
    echo '👑 You won the overall battle. Well played!'
elif (( computer_score > player_score )); then
    echo '🤖 The computer won the overall battle.'
    echo '💫 Rematch?'
else
    echo '⚖️ The overall battle is a tie!'
fi