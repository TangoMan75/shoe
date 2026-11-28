Describe 'test__get_latest_release_case.sh'
  Include ./test__get_latest_release_case.sh
  Before 'setup'
  After 'teardown'

  It 'test__get_latest_release_missing_arguments_should_return_expected_error'
    When call __case_run__ test__get_latest_release_missing_arguments_should_return_expected_error
    The status should be success
  End

  It 'test__get_latest_release_should_strip_version_prefix'
    When call __case_run__ test__get_latest_release_should_strip_version_prefix
    The status should be success
  End

  It 'test__get_latest_release_should_strip_v_prefix'
    When call __case_run__ test__get_latest_release_should_strip_v_prefix
    The status should be success
  End

  It 'test__get_latest_release_should_return_plain_tag'
    When call __case_run__ test__get_latest_release_should_return_plain_tag
    The status should be success
  End

End
