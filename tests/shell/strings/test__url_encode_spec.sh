Describe 'test__url_encode_case.sh'
  Include ./test__url_encode_case.sh
  It 'test_url_encode_should_encode_reserved_characters'
    When call __case_run__ test_url_encode_should_encode_reserved_characters
    The status should be success
  End

  It 'test_url_encode_should_keep_unreserved_characters'
    When call __case_run__ test_url_encode_should_keep_unreserved_characters
    The status should be success
  End

  It 'test_url_codec_should_roundtrip'
    When call __case_run__ test_url_codec_should_roundtrip
    The status should be success
  End

  It 'test_url_encode_fails_with_missing_argument'
    When call __case_run__ test_url_encode_fails_with_missing_argument
    The status should be success
  End

End
