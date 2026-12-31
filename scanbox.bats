@test "exit 1 if no name" {
	run bash scanbox.sh <<< ""
    [ "$status" -eq 1 ]
}
