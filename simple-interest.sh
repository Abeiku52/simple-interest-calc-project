#!/bin/bash

# Simple Interest Calculator
# Formula: Simple Interest = (Principal * Rate * Time) / 100

echo "Simple Interest Calculator"
echo "========================="
echo

# Function to validate if input is a positive number
validate_number() {
    local input=$1
    local field_name=$2
    
    # Check if input is empty
    if [[ -z "$input" ]]; then
        echo "Error: $field_name cannot be empty."
        return 1
    fi
    
    # Check if input is a valid number (integer or decimal)
    if ! [[ "$input" =~ ^[0-9]+\.?[0-9]*$ ]]; then
        echo "Error: $field_name must be a valid positive number."
        return 1
    fi
    
    # Check if input is positive
    if (( $(echo "$input <= 0" | bc -l) )); then
        echo "Error: $field_name must be greater than 0."
        return 1
    fi
    
    return 0
}

# Get Principal Amount
while true; do
    echo -n "Enter the principal amount: "
    read principal
    if validate_number "$principal" "Principal amount"; then
        break
    fi
done

# Get Rate of Interest
while true; do
    echo -n "Enter the rate of interest (% per annum): "
    read rate
    if validate_number "$rate" "Rate of interest"; then
        break
    fi
done

# Get Time Period
while true; do
    echo -n "Enter the time period (in years): "
    read time
    if validate_number "$time" "Time period"; then
        break
    fi
done

# Calculate Simple Interest
# Using bc for floating point arithmetic
simple_interest=$(echo "scale=2; $principal * $rate * $time / 100" | bc)

# Calculate Total Amount
total_amount=$(echo "scale=2; $principal + $simple_interest" | bc)

# Display Results
echo
echo "Calculation Results:"
echo "==================="
echo "Principal Amount: $principal"
echo "Rate of Interest: $rate% per annum"
echo "Time Period: $time years"
echo "Simple Interest: $simple_interest"
echo "Total Amount: $total_amount"
echo

echo "Formula used: Simple Interest = (Principal × Rate × Time) / 100"
echo "Thank you for using the Simple Interest Calculator!"