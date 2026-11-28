Describe 'test__generate_key_case.sh'
  Include ./test__generate_key_case.sh
  It 'test_generate_key_should_return_generated_key'
    When call __case_run__ test_generate_key_should_return_generated_key
    The status should be success
  End

  It 'test_generate_key_should_return_32_character_hex_string'
    When call __case_run__ test_generate_key_should_return_32_character_hex_string
    The status should be success
  End

End
