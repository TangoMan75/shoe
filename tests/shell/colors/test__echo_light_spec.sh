Describe 'test__echo_light_case.sh'
  Include ./test__echo_light_case.sh
  It 'test_echo_light_should_return_text'
    When call __case_run__ test_echo_light_should_return_text
    The status should be success
  End

End
