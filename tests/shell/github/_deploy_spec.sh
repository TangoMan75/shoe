# shellcheck shell=sh

Describe '_deploy'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/constants_echo_colors.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_info.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/github/_deploy.sh"

    setup_deploy_workspace() {
        deploy_dir="$(temp_dir)"
        mkdir "${deploy_dir}/dist"
        setup_stubs
    }

    teardown_deploy_workspace() {
        teardown_stubs
        rm -rf "${deploy_dir}"
    }

    # A git stub that only answers the commands _deploy is allowed to run.
    stub_git_for_deploy() {
        stub git "case \"\$*\" in
    'rev-parse --show-toplevel') echo /repo ;;
    'subtree split --prefix ${deploy_dir}/dist HEAD') echo abc123 ;;
    'push origin abc123:refs/heads/gh-pages --force') echo pushed ;;
    *) exit 1 ;;
esac"
    }

    # A git stub that only reports the repository root; everything else fails.
    stub_git_repository_only() {
        stub git "case \"\$*\" in
    'rev-parse --show-toplevel') echo /repo ;;
    *) exit 1 ;;
esac"
    }

    Before 'setup_deploy_workspace'
    After 'teardown_deploy_workspace'

    Context 'outside a git repository'
        Before 'stub git "exit 1"'

        It 'fails before inspecting the folder'
            When call _deploy "${deploy_dir}/dist"
            The status should be failure
            The error should equal \
                'error: not a git repository (or any of the parent directories)'
        End
    End

    Context 'inside a git repository'
        Before 'stub_git_for_deploy'

        It 'pushes the subtree to the gh-pages branch'
            When call _deploy "${deploy_dir}/dist"
            The status should be success
            The output should include \
                'git push origin "abc123":refs/heads/gh-pages --force'
            The output should include 'pushed'
        End
    End

    Context 'when the subtree split has no history'
        Before 'stub_git_repository_only'

        It 'fails without pushing an empty refspec'
            When call _deploy "${deploy_dir}/dist"
            The status should be failure
            The error should include '_deploy: no commit history for'
            The error should include "\"${deploy_dir}/dist\" on HEAD"
        End
    End

    Describe 'validation'
        Before 'stub_git_repository_only'

        It 'fails when the source folder is missing'
            When call _deploy
            The status should be failure
            The error should equal \
                'error: _deploy: some mandatory parameter is missing'
        End

        It 'fails when there are too many arguments'
            When call _deploy 'a' 'b'
            The status should be failure
            The error should equal 'error: _deploy: too many arguments (2)'
        End

        It 'fails when the source folder does not exist'
            When call _deploy 'nonexistent'
            The status should be failure
            The error should equal \
                'error: _deploy: "nonexistent" folder not found'
        End
    End
End
