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
declare -a visited
declare -a start_time
declare -a ct
declare -a execution_order
current_time=0
completed=0
for ((i=0; i<n; i++))
do
    visited[i]=0
done
while (( completed < n ))
do
    selected=-1
    for ((i=0; i<n; i++))
    do
        if (( visited[i] == 0 && at[i] <= current_time ))
        then
            if (( selected == -1 ))
            then
                selected=$i
            elif (( priority[i] < priority[selected] ))
            then
                selected=$i
            elif (( priority[i] == priority[selected] ))
            then
                if (( bt[i] < bt[selected] ))
                then
                    selected=$i
                elif (( bt[i] == bt[selected] && at[i] < at[selected] ))
                then
                    selected=$i
                fi
            fi
        fi
    done
    if (( selected == -1 ))
    then
        for ((i=0; i<n; i++))
        do
            if (( visited[i] == 0 ))
            then
                if (( selected == -1 || at[i] < at[selected] ))
                then
                    selected=$i
                fi
            fi
        done
        echo "CPU Idle from $current_time to ${at[selected]}"
        current_time=${at[selected]}
        continue
    fi
    start_time[selected]=$current_time
    current_time=$((current_time + bt[selected]))
    ct[selected]=$current_time
    echo "Current Time = $current_time"
    visited[selected]=1
    execution_order+=( "${pids[selected]}" )
    ((completed++))
done
echo ""
echo "========== Completion Time =========="
echo "PID       CT"

for ((i=0; i<n; i++))
do
    echo "${pids[i]}        ${ct[i]}"
done

echo "====================================="
echo "========== Turnaround Time =========="
echo "PID       TAT"

for ((i=0; i<n; i++))
do
    tat[i]=$((ct[i] - at[i]))
    echo "${pids[i]}        ${tat[i]}"
done
echo ""
echo "========== Waiting Time =========="
echo "PID       WT"

for ((i=0; i<n; i++))
do
    wt[i]=$((tat[i] - bt[i]))
    echo "${pids[i]}        ${wt[i]}"
done

echo "====================================="
echo ""
echo "========== Execution Sequence =========="
for ((i=0; i<n; i++))
do
    echo -n "${execution_order[i]} "
done
echo ""
echo "========================================="
