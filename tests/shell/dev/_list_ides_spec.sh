# shellcheck shell=sh

Describe '_list_ides'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/dev/_list_ides.sh"

    Before 'setup_stubs'
    After 'teardown_stubs'

    # Create executable stubs for the given IDE names. The stub directory
    # already exposes the shell plumbing, including printf.
    ide_stubs() {
        for __name__ in "$@"; do
            stub "${__name__}" 'exit 0'
        done
    }

    Context 'when no IDE is installed'
        It 'prints nothing'
            set_path "${__stub_dir__}"

            When call _list_ides
            The status should be success
            The output should equal ''
        End
    End

    Context 'when some IDEs are installed'
        It 'lists the installed IDEs in the expected order'
            ide_stubs code nano vim
            set_path "${__stub_dir__}"

            When call _list_ides
            The status should be success
            The output should equal 'code nano vim '
        End
    End

    Context 'when every supported IDE is installed'
        It 'lists all supported IDEs in the expected order'
            ide_stubs antigravity atom clion code codium cursor \
                intellij-idea-community micro nano nvim phpstorm pycharm \
                pycharm-community subl vim webstorm windsurf zed
            set_path "${__stub_dir__}"

            When call _list_ides
            The output should equal 'antigravity atom clion code codium cursor intellij-idea-community micro nano nvim phpstorm pycharm pycharm-community subl vim webstorm windsurf zed '
        End
    End
End
