#!/bin/bash

TARGET_SCRIPT="./main.sh"

if [ ! -f "$TARGET_SCRIPT" ]; then
    echo "Error: $TARGET_SCRIPT not found in current directory."
    exit 1
fi

run_case() {
    local title="$1"
    local input_data="$2"

    echo ""
    echo "============================================================"
    echo "$title"
    echo "============================================================"
    printf "%s" "$input_data" | bash "$TARGET_SCRIPT"
    echo "============================================================"
}

# Scenario 1: All processes arrive at time 0 (with equal priorities)
# P1: AT=0, BT=6, Prio=2
# P2: AT=0, BT=3, Prio=1
# P3: AT=0, BT=4, Prio=2
# P4: AT=0, BT=2, Prio=2
case1_input=$(cat <<'EOF'
4
P1
6
0
2
P2
3
0
1
P3
4
0
2
P4
2
0
2
EOF
)

# Scenario 2: Different arrival times, no CPU idle (with equal priorities)
# P1: AT=0, BT=5, Prio=3
# P2: AT=2, BT=4, Prio=1
# P3: AT=4, BT=2, Prio=1
# P4: AT=6, BT=3, Prio=2
case2_input=$(cat <<'EOF'
4
P1
5
0
3
P2
4
2
1
P3
2
4
1
P4
3
6
2
EOF
)

# Scenario 3: Different arrival times with CPU idle period (with equal priorities)
# P1: AT=0, BT=3, Prio=2
# P2: AT=6, BT=4, Prio=1
# P3: AT=7, BT=2, Prio=1
# P4: AT=8, BT=5, Prio=3
case3_input=$(cat <<'EOF'
4
P1
3
0
2
P2
4
6
1
P3
2
7
1
P4
5
8
3
EOF
)

run_case "Test Case 1: All Arrive at Time 0" "$case1_input"
run_case "Test Case 2: Different Arrival Times, No Idle" "$case2_input"
run_case "Test Case 3: Different Arrival Times, With CPU Idle" "$case3_input"