#!/usr/bin/env bash

STAMP=/home/.timestamp
SEVEN_DAYS=$((7 * 24 * 60 * 60))

# Refuse symlinks so the script won't change or write to an unexpected target.
if [[ -L "$STAMP" ]]; then
    printf 'Error: %s is a symlink; refusing to use it.\n' "$STAMP" >&2
    exit 1
fi

now=$(date +%s) || exit 1

if [[ ! -e "$STAMP" ]]; then
    doas install -m 0777 /dev/null "$STAMP" || {
        echo "Could not create $STAMP"
        exit 1
    }
    printf '%s\n' "$now" > "$STAMP" || {
        echo "Could not write to $STAMP"
        exit 1
    }
    saved=$now
else
    doas chmod 0777 "$STAMP" || {
        echo "Could not chmod $STAMP"
        exit 1
    }

    if ! IFS= read -r saved < "$STAMP" || [[ ! "$saved" =~ ^[0-9]+$ ]]; then
        echo "Timestamp is missing or invalid; resetting it."
        printf '%s\n' "$now" > "$STAMP" || exit 1
        saved=$now
    fi
fi
echo "Checking if pins are up to date(within 7 days)"
sleep 1
if (( now - saved > SEVEN_DAYS )); then
    read -r -p "Pins are more than 7 days old. Update them? [Y/n] " answer
    answer=${answer:-y}

    case "$answer" in
        y|Y|yes|YES)
            if nix-shell -p npins --quiet --run \
                'doas npins -d /etc/nixos/npins/ update'
            then
                now=$(date +%s) || exit 1
                printf '%s\n' "$now" > "$STAMP" || {
                    echo "Pins updated, but could not update $STAMP"
                    exit 1
                }
            else
                echo "Pins update failed; timestamp was not changed."
            fi
            ;;
        *)
            echo "Skipping pins update."
            ;;
    esac
else
echo " "
echo "Pins are up to date."
fi

echo
echo "Choose a nixos-rebuild action:"
echo "  [1] switch: updates and switches to the new config."
echo "  [2] boot: updates and sets as the default boot option."
echo "  [3] test: downloads and tests the config but doesn't build or switch."
echo "  [4] build: Builds the config but doesn't activate or set a default boot option."
echo "  [5] edit: opens configuration.nix in nano."
echo "  [6] repl opens configuration.nix in nix repl."
echo "  [7] dry-build: tests the config but without downloading."
echo "  [8] dry-run: tests the config and also shows what services will be downloaded."
echo "  [9] dry-activate: tests what would happen if you activate a nixos build."
echo "  [0] list-generations: lists all the existing generations."

while true; do
    read -r -p "Choice [1]: " choice
    choice=${choice:-1}

    case "$choice" in
        1)  action=switch ;;
        2)  action=boot ;;
        3)  action='test' ;;
        4)  action=build ;;
        5)  action=edit ;;
        6)  action=repl ;;
        7)  action=dry-build ;;
        8)  action=dry-run ;;
        9)  action=dry-activate ;;
        0) action=list-generations ;;
        *)  echo "Enter a number from 1 to 13."; continue ;;
    esac
    break
done

exec doas nixos-rebuild "$action"
