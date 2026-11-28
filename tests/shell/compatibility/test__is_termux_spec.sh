Describe 'test__is_termux_case.sh'
  Include ./test__is_termux_case.sh
  It 'test_is_termux_returns_false_when_termux_folder_is_missing'
    When call __case_run__ test_is_termux_returns_false_when_termux_folder_is_missing
    The status should be success
  End

End
