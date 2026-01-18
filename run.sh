#!/bin/sh

sudo pacman -S python --needed
cd /tmp
if [ -d "absolutely-proprietary" ]; then
    cd absolutely-proprietary
    git pull
else
    git clone https://github.com/vmavromatis/absolutely-proprietary.git
    cd absolutely-proprietary
fi

# We don't want to re-download every time the script is run. However, we will
# occasionally want to re-download to update the list. Therefore, we check if
# the list is more than 7 days old.
if [ ! -f "blacklist.txt" ] || [ "$(find "blacklist.txt" -mtime +7 -print)" ]; then
    wget "https://git.parabola.nu/blacklist.git/plain/blacklist.txt"
fi

if [ ! -f "aur-blacklist.txt" ] || [ "$(find "aur-blacklist.txt" -mtime +7 -print)" ]; then
    wget "https://git.parabola.nu/blacklist.git/plain/aur-blacklist.txt"
fi

# sudo pip install -r requirements.txt -U
python absolutely_proprietary/__init__.py
