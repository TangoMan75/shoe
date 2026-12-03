# shellcheck shell=sh

Describe '_git_hooks'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_link.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_file_url.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_git_hooks.sh"

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'copies the hooks folder into the git hooks directory'
            mkdir .githooks
            printf '#!/bin/sh\n' > .githooks/pre-commit

            When call _git_hooks '.githooks'
            The path '.git/hooks/pre-commit' should be exist
            The path '.git/hooks/pre-commit' should be executable
            The output should include 'cp -R'
            The status should be success
        End

        It 'replaces the existing hooks directory'
            mkdir .githooks
            printf '#!/bin/sh\n' > .githooks/pre-commit
            mkdir -p .git/hooks
            printf '#!/bin/sh\n' > .git/hooks/obsolete

            When call _git_hooks '.githooks'
            The path '.git/hooks/pre-commit' should be exist
            The path '.git/hooks/obsolete' should not be exist
            The output should include 'rm -rf'
            The status should be success
        End

        It 'fails when the source folder does not exist'
            When call _git_hooks 'nope'
            The error should equal 'error: _git_hooks: "nope" folder not found'
            The status should be failure
        End

        It 'fails when the source folder is missing'
            When call _git_hooks
            The error should equal 'error: _git_hooks: some mandatory parameter is missing'
            The status should be failure
        End

        It 'fails with too many arguments'
            When call _git_hooks a b
            The error should equal 'error: _git_hooks: too many arguments (2)'
            The status should be failure
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _git_hooks '.githooks'
            The error should equal 'error: not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End
End
