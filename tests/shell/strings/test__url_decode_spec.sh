Describe 'test__url_decode_case.sh'
  Include ./test__url_decode_case.sh
  It 'test_url_decode_should_decode_percent_sequences'
    When call __case_run__ test_url_decode_should_decode_percent_sequences
    The status should be success
  End

  It 'test_url_decode_should_decode_utf8_sequences'
    When call __case_run__ test_url_decode_should_decode_utf8_sequences
    The status should be success
  End

  It 'test_url_decode_should_return_plain_string_unchanged'
    When call __case_run__ test_url_decode_should_return_plain_string_unchanged
    The status should be success
  End

  It 'test_url_decode_fails_with_missing_argument'
    When call __case_run__ test_url_decode_fails_with_missing_argument
    The status should be success
  End

End
