Describe 'test__sha256_case.sh'
  Include ./test__sha256_case.sh
  Before 'setup'
  After 'teardown'

  It 'test_sha256_returns_sha256sum'
    When call __case_run__ test_sha256_returns_sha256sum
    The status should be success
  End

  It 'test_sha256_returns_shasum_with_algorithm'
    When call __case_run__ test_sha256_returns_shasum_with_algorithm
    The status should be success
  End

  It 'test_sha256_returns_openssl_with_digest'
    When call __case_run__ test_sha256_returns_openssl_with_digest
    The status should be success
  End

  It 'test_sha256_fails_when_no_command_found'
    When call __case_run__ test_sha256_fails_when_no_command_found
    The status should be success
  End

End
