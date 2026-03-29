#!/bin/bash
# Script 2: FOSS Package Inspector

PACKAGE="git"

# Check if package is installed
if dpkg -l | grep -q "^ii  $PACKAGE"; then
    echo "$PACKAGE is installed."
    dpkg -s $PACKAGE | grep -E 'Version|Maintainer'
else
    echo "$PACKAGE is NOT installed."
fi

# Case statement
case $PACKAGE in
    git) echo "Git: distributed version control that powers modern development" ;;
    apache2) echo "Apache: backbone of the web" ;;
    mysql-server) echo "MySQL: open-source database system" ;;
    vlc) echo "VLC: plays almost any media file" ;;
    *) echo "Unknown package" ;;
esac
