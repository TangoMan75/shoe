# shellcheck shell=sh

Describe '_get_git_remote_url'
    Include "${SHELLSPEC_PROJECT_ROOT}/tests/shell/git/support.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/git/_get_git_remote_url.sh"

    add_remotes() {
        git remote add origin 'git@github.com:owner/repository.git'
        git remote add ssh 'ssh://git@gitlab.com/group/project.git'
        git remote add https 'https://github.com/owner/repo.git'
        git remote add http 'http://example.com/owner/repo'
        git remote add local '/srv/git/repo.git'
    }

    Context 'inside a git repository'
        Before 'spec_setup_repo'
        After 'spec_teardown_repo'

        Before 'add_remotes'

        It 'converts a scp like ssh url from origin by default'
            When call _get_git_remote_url
            The output should equal 'https://github.com/owner/repository'
            The status should be success
        End

        It 'converts an ssh url'
            When call _get_git_remote_url ssh
            The output should equal 'https://gitlab.com/group/project'
            The status should be success
        End

        It 'keeps an https url and drops the .git suffix'
            When call _get_git_remote_url https
            The output should equal 'https://github.com/owner/repo'
            The status should be success
        End

        It 'keeps an http url'
            When call _get_git_remote_url http
            The output should equal 'http://example.com/owner/repo'
            The status should be success
        End

        It 'fails for an unsupported url'
            # Git for Windows stores an absolute path as a drive path.
            Skip if 'paths are rewritten on Windows' is_windows

            When call _get_git_remote_url local
            The error should equal 'error: _get_git_remote_url: unsupported url "/srv/git/repo.git"'
            The status should be failure
        End

        It 'fails for an unknown remote'
            When call _get_git_remote_url nope
            The error should equal 'error: _get_git_remote_url: remote "nope" not found'
            The status should be failure
        End

        It 'fails with too many arguments'
            When call _get_git_remote_url origin extra
            The error should equal 'error: _get_git_remote_url: too many arguments (2)'
            The status should be failure
        End
    End
End
