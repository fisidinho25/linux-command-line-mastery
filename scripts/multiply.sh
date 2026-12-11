#!/bin/bash
# Multiplication script: prompts for two numbers and prints their product
read -p "Enter First Number - " first
read -p "Enter Second Number - " second
mul=$((first * second))
echo "The product of the two numbers $first * $second = $mul"
