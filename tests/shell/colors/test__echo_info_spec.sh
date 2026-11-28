Describe 'test__echo_info_case.sh'
  Include ./test__echo_info_case.sh
  It 'test_echo_info_should_return_text'
    When call __case_run__ test_echo_info_should_return_text
    The status should be success
  End

End
