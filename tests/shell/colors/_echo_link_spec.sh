# shellcheck shell=sh

Describe '_echo_link'
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_error.sh"
    Include "${SHELLSPEC_PROJECT_ROOT}/src/shell/colors/_echo_link.sh"

    # Replace the escape sequences with readable markers so assertions stay
    # independent from the terminal detection done in constants_echo_colors.
    # The markers must not be a bare "<" or ">": pdksh and its derivatives
    # (loksh, oksh) implement test as a recursive descent parser where those
    # words are binary comparison operators, so "[ -z < ]" is a syntax error.
    Before '_LINK_START="<link>"; _LINK_END="</link>"'

    It 'prints the URL as the text by default'
        When call _echo_link 'https://example.com'
        The output should equal \
            '<link>https://example.com</link>https://example.com<link></link>'
        The status should be success
    End

    It 'prints the provided text as the clickable label'
        When call _echo_link 'https://example.com' 'example'
        The output should equal \
            '<link>https://example.com</link>example<link></link>'
    End

    It 'interprets backslash escapes in the text'
        When call _echo_link 'https://example.com' 'hello\nworld'
        The output should equal \
            "$(printf '<link>https://example.com</link>hello\nworld<link></link>')"
    End

    Context 'when hyperlinks are disabled'
        Before '_LINK_START=""; _LINK_END=""'

        It 'prints the text only'
            When call _echo_link 'https://example.com' 'example'
            The output should equal 'example'
        End

        It 'prints the URL once when no text is provided'
            When call _echo_link 'https://example.com'
            The output should equal 'https://example.com'
        End
    End

    It 'fails when the URL is missing'
        When call _echo_link
        The error should equal 'error: _echo_link: some mandatory parameter is missing'
        The status should be failure
    End

    It 'fails with too many arguments'
        When call _echo_link 'https://example.com' 'example' 'extra'
        The error should equal 'error: _echo_link: too many arguments (3)'
        The status should be failure
    End
End
