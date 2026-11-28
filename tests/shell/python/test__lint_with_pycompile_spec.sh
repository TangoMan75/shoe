Describe 'test__lint_with_pycompile_case.sh'
  Include ./test__lint_with_pycompile_case.sh
  It 'test_lint_with_pycompile_should_compile_python_files'
    When call __case_run__ test_lint_with_pycompile_should_compile_python_files
    The status should be success
  End

End
