#!/usr/bin/env bats
# =============================================================================
# hello.bats  —  Slide 66: automated tests with Bats
# =============================================================================
#  Install: sudo apt install bats       Run: bats hello.bats
#
#  run CMD        runs CMD and saves $status (exit code) and $output
#  Each line in a @test is a check: if one fails, the test fails.
# =============================================================================

setup() {
    cd "$BATS_TEST_DIRNAME"
}

@test "greets a name" {
    run bash hello.sh Amine
    [ "$status" -eq 0 ]
    [ "$output" = "Hello, Amine" ]
}

@test "fails without a name" {
    run bash hello.sh
    [ "$status" -ne 0 ]
}
