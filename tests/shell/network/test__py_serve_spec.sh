Describe 'test__py_serve_case.sh'
  Include ./test__py_serve_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_py_serve_should_serve_docroot_with_default_values'
    When call __case_run__ test_py_serve_should_serve_docroot_with_default_values
    The status should be success
  End

  It 'test_py_serve_should_serve_docroot_with_given_ip_and_port'
    When call __case_run__ test_py_serve_should_serve_docroot_with_given_ip_and_port
    The status should be success
  End

  It 'test_py_serve_fails_with_missing_argument'
    When call __case_run__ test_py_serve_fails_with_missing_argument
    The status should be success
  End

  It 'test_py_serve_fails_with_nonexistent_folder'
    When call __case_run__ test_py_serve_fails_with_nonexistent_folder
    The status should be success
  End

  It 'test_py_serve_fails_with_too_many_arguments'
    When call __case_run__ test_py_serve_fails_with_too_many_arguments
    The status should be success
  End

End
