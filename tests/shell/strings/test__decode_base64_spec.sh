Describe 'test__decode_base64_case.sh'
  Include ./test__decode_base64_case.sh
  It 'test_decode_base64_should_decode_string'
    When call __case_run__ test_decode_base64_should_decode_string
    The status should be success
  End

  It 'test_decode_base64_fails_with_missing_argument'
    When call __case_run__ test_decode_base64_fails_with_missing_argument
    The status should be success
  End

End
