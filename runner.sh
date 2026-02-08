#!/bin/bash

default_steampath="/home/user/.local/share/Steam"
exe_path="/path/to/executable/" #Textractor/x86/Textractor.exe


if [[ -z $1 ]]; then
    echo "No appid"
else
the_path="$default_steampath/steamapps/compatdata/$1"
export STEAM_COMPAT_DATA_PATH="$the_path"
export WINEPREFIX="$the_path"
export STEAM_COMPAT_CLIENT_INSTALL_PATH="$HOME/.steam/steam"
echo "listing proton versions..."
ls "$default_steampath/steamapps/common/"|grep Proton
    protons=()
    while IFS= read -r dir; do
        if [[ "$dir" == Proton* ]]; then
            protons+=("$dir")
        fi
    done < <(ls "$default_steampath/steamapps/common/")

    # Display Proton options
    for i in "${!protons[@]}"; do
        echo "$i) ${protons[$i]}"
    done

    echo "select a Proton version by number:"
    read -r choice

    if [[ $choice =~ ^[0-9]+$ ]] && [ "$choice" -lt "${#protons[@]}" ]; then
        selected_proton="${protons[$choice]}"

        # Run the application using the selected Proton version
        proton_path="$default_steampath/steamapps/common/$selected_proton/proton"
        "$proton_path" run "$exe_path"
    else
        echo "invalid selection"
    fi
fi
