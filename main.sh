#!/bin/bash
read -p "Enter the number of processes: " n
while ! [[ "$n" =~ ^[0-9]+$ ]] || (( n == 0 ))
do
    echo "Invalid input! Enter a positive integer."
    read -p "Enter the number of processes: " n
done
declare -a pids
declare -a bt
declare -a at
declare -a priority
for ((i=0; i<n; i++))
do
    echo "Process $((i+1)):"
    read -p "Enter Process ID: " pids[i]
    while [[ -z "${pids[i]}" ]]
    do
        echo "Invalid PID! ID cannot be empty."
        read -p "Enter Process ID: " pids[i]
    done
    duplicate=0
    for ((j=0; j<i; j++))
    do
        if [[ "${pids[i]}" == "${pids[j]}" ]]
        then
            duplicate=1
            break
        fi
    done
    while (( duplicate == 1 ))
    do
        echo "Duplicate PID! Enter another ID."
        read -p "Enter Process ID: " pids[i]
        duplicate=0
        for ((j=0; j<i; j++))
        do
            if [[ "${pids[i]}" == "${pids[j]}" ]]
            then
                duplicate=1
                break
            fi
        done
    done
    read -p "Enter Burst Time: " bt[i]
    while ! [[ "${bt[i]}" =~ ^[0-9]+$ ]]
    do
        echo "Invalid Burst Time!"
        read -p "Enter Burst Time: " bt[i]
    done
    read -p "Enter Arrival Time: " at[i]
    while ! [[ "${at[i]}" =~ ^[0-9]+$ ]]
    do
        echo "Invalid Arrival Time!"
        read -p "Enter Arrival Time: " at[i]
    done
    read -p "Enter Priority: " priority[i]
    while ! [[ "${priority[i]}" =~ ^[0-9]+$ ]]
    do
        echo "Invalid Priority!"
        read -p "Enter Priority: " priority[i]
    done
done
echo "================ Processes List ================"
echo "PID       BT       AT       Priority"
for ((i=0; i<n; i++))
do
    echo "${pids[i]}        ${bt[i]}        ${at[i]}        ${priority[i]}"
done
echo "================================================="
