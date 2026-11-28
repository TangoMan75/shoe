Describe 'test__print_synopsis_case.sh'
  Include ./test__print_synopsis_case.sh
  It 'test_print_synopsis_fails_with_missing_arguments'
    When call __case_run__ test_print_synopsis_fails_with_missing_arguments
    The status should be success
  End

  It 'test_classic_annotations_should_return_expected_string'
    When call __case_run__ test_classic_annotations_should_return_expected_string
    The status should be success
  End

  It 'test_print_synopsis_fails_with_missing_annotations'
    When call __case_run__ test_print_synopsis_fails_with_missing_annotations
    The status should be success
  End

  It 'test_print_synopsis_fails_with_too_many_arguments'
    When call __case_run__ test_print_synopsis_fails_with_too_many_arguments
    The status should be success
  End

  It 'test_classic_annotations_should_return_expected_markdown_string'
    When call __case_run__ test_classic_annotations_should_return_expected_markdown_string
    The status should be success
  End

  It 'test_classic_annotations_should_render_options_and_flags'
    When call __case_run__ test_classic_annotations_should_render_options_and_flags
    The status should be success
  End

  It 'test_classic_annotations_should_render_options_and_flags_as_markdown'
    When call __case_run__ test_classic_annotations_should_render_options_and_flags_as_markdown
    The status should be success
  End

  It 'test_classic_annotations_should_render_constraints'
    When call __case_run__ test_classic_annotations_should_render_constraints
    The status should be success
  End

  It 'test_classic_annotations_should_render_constraints_as_markdown'
    When call __case_run__ test_classic_annotations_should_render_constraints_as_markdown
    The status should be success
  End

End
