# shellcheck shell=sh

Describe '_is_root'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/system/_is_root.sh"

    Context 'when the current user is root'
        Before 'id() { printf "uid=0(root) gid=0(root) groups=0(root)\n"; }'

        It 'returns success'
            When call _is_root
            The status should be success
            The output should equal ''
        End
    End

    Context 'when the current user is not root'
        Before 'id() { printf "uid=1000(matthias) gid=1000(matthias) groups=1000(matthias)\n"; }'

        It 'returns failure'
            When call _is_root
            The status should be failure
        End
    End

    Context 'when id fails'
        Before 'id() { printf "no such user\n"; exit 1; }'

        It 'returns failure'
            When call _is_root
            The status should be failure
        End
    End
End
