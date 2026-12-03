# shellcheck shell=sh

Describe '_get_commit_body'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_danger.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/strings/_trim.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_commit_body.sh"

    # Add a commit whose message has a subject and a two line body.
    add_commit_with_body() {
        printf 'feat: Subject\n\nBody line one.\nBody line two.\n' \
            > message.txt
        git commit -q --allow-empty -F message.txt
    }

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        It 'returns the body of the HEAD commit'
            add_commit_with_body

            When call _get_commit_body
            The line 1 of output should equal 'Body line one.'
            The line 2 of output should equal 'Body line two.'
            The status should be success
        End

        It 'returns nothing when the commit has no body'
            When call _get_commit_body
            The output should equal ''
            The status should be success
        End
    End

    Context 'outside a git repository'
        Before 'spec_setup_outside_repo'
        After 'spec_teardown_outside_repo'

        It 'reports that this is not a repository'
            When call _get_commit_body
            The output should equal 'error: Not a git repository (or any of the parent directories)'
            The status should be failure
        End
    End

    Context 'without git installed'
        Before 'spec_setup_limited_path'
        After 'spec_teardown_limited_path'

        It 'reports the missing dependency'
            When call _get_commit_body
            The output should equal 'error: git required, enter: "sudo apt-get install -y git" to install'
            The status should be failure
        End
    End
End
