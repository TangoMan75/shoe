Describe 'test__encode_base64_case.sh'
  Include ./test__encode_base64_case.sh
  It 'test_encode_base64_should_encode_string'
    When call __case_run__ test_encode_base64_should_encode_string
    The status should be success
  End

  It 'test_base64_should_roundtrip'
    When call __case_run__ test_base64_should_roundtrip
    The status should be success
  End

  It 'test_encode_base64_fails_with_missing_argument'
    When call __case_run__ test_encode_base64_fails_with_missing_argument
    The status should be success
  End

End
