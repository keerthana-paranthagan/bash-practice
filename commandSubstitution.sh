#!/bin/bash
# Script: 01_hello.sh
# Purpose: Demonstrate variables, echo, read, exit codes

# ---- VARIABLES ----
script_name="Hello World Script"
author="Your Name"
version="1.0"

# ---- DISPLAY INFO ----
echo "=============================="
echo "  $script_name"
echo "  By: $author | v$version"
echo "=============================="
echo ""

# ---- USER INPUT ----
read -p "What is your name? " user_name
read -p "What city are you from? " city

# ---- COMMAND SUBSTITUTION ----
current_time=$(date "+%H:%M:%S")
current_date=$(date "+%Y-%m-%d")
logged_in_as=$(whoami)

# ---- OUTPUT ----
echo ""
echo "Hello, $user_name from $city!"
echo "Current time: $current_time"
echo "Today's date: $current_date"
echo "Running as user: $logged_in_as"

# ---- EXIT CODES DEMO ----
echo ""
echo "Checking if /tmp exists..."
ls /tmp > /dev/null 2>&1    # redirect all output to /dev/null (throw it away)
echo "Exit code was: $?"    # should be 0

echo "Checking fake directory..."
ls /fake_dir_xyz > /dev/null 2>&1
echo "Exit code was: $?"    # should be non-zero

exit 0