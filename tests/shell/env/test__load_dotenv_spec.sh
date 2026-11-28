Describe 'test__load_dotenv_case.sh'
  Include ./test__load_dotenv_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_load_dotenv_should_load_environment_specific_file'
    When call __case_run__ test_load_dotenv_should_load_environment_specific_file
    The status should be success
  End

  It 'test_load_dotenv_should_fallback_to_env_local'
    When call __case_run__ test_load_dotenv_should_fallback_to_env_local
    The status should be success
  End

  It 'test_load_dotenv_should_fallback_to_env'
    When call __case_run__ test_load_dotenv_should_fallback_to_env
    The status should be success
  End

  It 'test_load_dotenv_fails_without_dotenv_file'
    When call __case_run__ test_load_dotenv_fails_without_dotenv_file
    The status should be success
  End

  It 'test_load_dotenv_fails_with_invalid_environment_name'
    When call __case_run__ test_load_dotenv_fails_with_invalid_environment_name
    The status should be success
  End

End
