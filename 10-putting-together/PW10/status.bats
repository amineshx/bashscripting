#!/usr/bin/env bats
# TP 10 bonus: tests for status.sh.   Run: bats status.bats
setup() {
    cd "$BATS_TEST_DIRNAME"
}

@test "full report shows every section" {
    run ./status.sh -w 100
    [ "$status" -eq 0 ]
    [[ $output == *"== System =="* ]]
    [[ $output == *"== Memory =="* ]]
    [[ $output == *"== Disk (warning at 100 %) =="* ]]
    [[ $output == *"Top 5 processes"* ]]
}

@test "-w 0 warns about every disk and exits 2" {
    run ./status.sh -w 0
    [ "$status" -eq 2 ]
    [[ $output == *"Warning:"* ]]
}

@test "-w rejects a value that is not a number" {
    run ./status.sh -w abc
    [ "$status" -eq 1 ]
    [[ $output == *"percentage"* ]]
}

@test "-w without a value is an error" {
    run ./status.sh -w
    [ "$status" -eq 1 ]
}

@test "unknown option is an error" {
    run ./status.sh -x
    [ "$status" -eq 1 ]
}

@test "menu: invalid choice, then Quit" {
    run bash -c 'printf "9\n7\n" | ./status.sh --menu'
    [ "$status" -eq 0 ]
    [[ $output == *"Invalid option: 9"* ]]
}
