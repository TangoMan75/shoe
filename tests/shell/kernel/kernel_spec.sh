# shellcheck shell=sh

# The kernel files execute the kernel as soon as they are sourced, so they
# cannot be Included in a spec. Each context assembles a temporary shoe
# script from the source modules and runs it in a subprocess instead.

Describe 'kernel'
    setup_kernels() {
        __kernel_dir__="$(temp_dir)" || return 1

        __light_script__="${__kernel_dir__}/light.sh"
        {
            cat "${SRC_DIR}/shell/header.sh"
            cat "${SRC_DIR}/shell/colors/constants_echo_colors.sh"
            cat "${SRC_DIR}/shell/colors/_echo_error.sh"
            cat "${SRC_DIR}/shell/colors/_escape_printf.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_functions_names.sh"
            cat "${SRC_DIR}/shell/validation/_check_duplicate_functions.sh"
            cat <<'SCRIPT'
hello() {
    printf 'hello\n'
}

fail() {
    return 3
}

_default() {
    printf 'default\n'
}

_before() {
    printf 'before\n'
}

_after() {
    printf 'after\n'
}
SCRIPT
            cat "${SRC_DIR}/shell/kernel/_light_kernel.sh"
        } > "${__light_script__}"
        chmod +x "${__light_script__}"

        __medium_script__="${__kernel_dir__}/medium.sh"
        {
            cat "${SRC_DIR}/shell/header.sh"
            cat "${SRC_DIR}/shell/colors/constants_echo_colors.sh"
            cat "${SRC_DIR}/shell/colors/_echo_error.sh"
            cat "${SRC_DIR}/shell/colors/_escape_printf.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_functions_names.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_flags.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_options.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_constraint.sh"
            cat "${SRC_DIR}/shell/validation/_check_duplicate_functions.sh"
            cat "${SRC_DIR}/shell/validation/_is_valid.sh"
            cat "${SRC_DIR}/shell/validation/_validate.sh"
            cat <<'SCRIPT'
## Verbose output
verbose=false

## Greet somebody
##
## @namespace tests/kernel
hello() {
    printf 'hello:%s\n' "${verbose}"
}

_default() {
    printf 'default\n'
}

_before() {
    printf 'before\n'
}

_after() {
    printf 'after\n'
}
SCRIPT
            cat "${SRC_DIR}/shell/kernel/_medium_kernel.sh"
        } > "${__medium_script__}"
        chmod +x "${__medium_script__}"

        __full_script__="${__kernel_dir__}/full.sh"
        {
            cat "${SRC_DIR}/shell/header.sh"
            cat "${SRC_DIR}/shell/colors/constants_echo_colors.sh"
            cat "${SRC_DIR}/shell/colors/_echo_error.sh"
            cat "${SRC_DIR}/shell/colors/_escape_printf.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_functions_names.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_flags.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_options.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_constraint.sh"
            cat "${SRC_DIR}/shell/reflexion/_get_function_parameters.sh"
            cat "${SRC_DIR}/shell/shoedoc/_get_shoedoc.sh"
            cat "${SRC_DIR}/shell/shoedoc/_get_function_shoedoc.sh"
            cat "${SRC_DIR}/shell/validation/_check_duplicate_functions.sh"
            cat "${SRC_DIR}/shell/validation/_is_valid.sh"
            cat "${SRC_DIR}/shell/validation/_validate.sh"
            cat "${SRC_DIR}/shell/validation/_validate_positionals.sh"
            cat <<'SCRIPT'
## Verbose output
verbose=false

## Recipient name
name='World'

## Greet somebody
##
## @namespace tests/kernel
## @param {str} <who> (default:"World") The recipient.
## @option {str} <prefix> [-p|--prefix] (default:"") Output prefix.
## @flag <loud> [-l|--loud] Uppercase the output.
greet() {
    printf '%s|%s|%s|%s|%s\n' "${prefix}" "${who}" "${loud}" "${verbose}" "${name}"
}

## Print a validated number
##
## @namespace tests/kernel
## @param {int} <number> /^[0-9]+$/ (required) A number.
number() {
    printf 'number:%s\n' "${number}"
}

## Print a literal default
##
## @namespace tests/kernel
## @option {str} <marker> [-m|--marker] (default:`uname`) A literal default.
showmarker() {
    printf 'marker:%s\n' "${marker}"
}

## Command owning a reserved parameter name
##
## @namespace tests/kernel
## @param {str} <__command__> (default:"id") Reserved.
hijack() {
    printf 'hijack\n'
}

_default() {
    printf 'default\n'
}
SCRIPT
            cat "${SRC_DIR}/shell/kernel/_kernel.sh"
        } > "${__full_script__}"
        chmod +x "${__full_script__}"
    }

    cleanup_kernels() {
        rm -rf "${__kernel_dir__}"
    }

    BeforeAll 'setup_kernels'
    AfterAll 'cleanup_kernels'

    Context 'light kernel'
        It 'runs the default hook without arguments'
            When run sh "${__light_script__}"
            The output should equal 'default'
            The status should be success
        End

        It 'runs a public command with its hooks'
            When run sh "${__light_script__}" hello
            The output should equal 'before
hello
after'
            The status should be success
        End

        It 'reports an unknown command'
            When run sh "${__light_script__}" nope
            The error should equal 'error: "nope" is not a valid command'
            The status should be failure
        End

        It 'rejects more than one argument'
            When run sh "${__light_script__}" hello hello
            The error should include 'only one command may run at a time'
            The status should be failure
        End

        It 'does not run the after hook when the command fails'
            When run sh "${__light_script__}" fail
            The output should equal 'before'
            The status should equal 3
        End
    End

    Context 'medium kernel'
        It 'runs the default hook without arguments'
            When run sh "${__medium_script__}"
            The output should equal 'default'
            The status should be success
        End

        It 'runs a command and its hooks'
            When run sh "${__medium_script__}" hello
            The output should equal 'before
hello:false
after'
            The status should be success
        End

        It 'accepts a global flag before the command'
            When run sh "${__medium_script__}" -v hello
            The output should include 'hello:true'
            The status should be success
        End

        It 'accepts a global flag after the command'
            When run sh "${__medium_script__}" hello -v
            The output should include 'hello:true'
            The status should be success
        End

        It 'rejects command arguments'
            When run sh "${__medium_script__}" hello extra
            The error should equal 'error: "extra" is not a valid command'
            The status should be failure
        End

        It 'rejects two commands'
            When run sh "${__medium_script__}" hello hello
            The error should equal 'error: only one command at a time'
            The status should be failure
        End
    End

    Context 'full kernel'
        It 'binds a positional parameter'
            When run sh "${__full_script__}" greet Alice
            The output should equal '|Alice|false|false|World'
            The status should be success
        End

        It 'applies a positional default'
            When run sh "${__full_script__}" greet
            The output should equal '|World|false|false|World'
            The status should be success
        End

        It 'parses a command option and flag'
            When run sh "${__full_script__}" greet -p '> ' -l Alice
            The output should equal '> |Alice|true|false|World'
            The status should be success
        End

        It 'parses a global option'
            When run sh "${__full_script__}" --name Bob greet
            The output should equal '|World|false|false|Bob'
            The status should be success
        End

        It 'keeps arguments after a literal double dash as positionals'
            When run sh "${__full_script__}" greet -- -l
            The output should equal '|-l|false|false|World'
            The status should be success
        End

        It 'rejects an unknown option'
            When run sh "${__full_script__}" greet --nope
            The error should equal 'error: "--nope" is not a valid parameter'
            The status should be failure
        End

        It 'rejects an option without a value'
            When run sh "${__full_script__}" greet -p
            The error should include 'requires value'
            The status should be failure
        End

        It 'rejects two commands'
            When run sh "${__full_script__}" greet greet
            The error should equal 'error: only one command at a time'
            The status should be failure
        End

        It 'runs the default hook without arguments'
            When run sh "${__full_script__}"
            The output should equal 'default'
            The status should be success
        End

        It 'ignores an inherited __script__'
            When run env __script__="${__kernel_dir__}/forged.sh" \
                sh "${__full_script__}" greet Alice
            The output should equal '|Alice|false|false|World'
            The status should be success
        End

        It 'rejects a positional value that does not match its constraint'
            When run sh "${__full_script__}" number nope
            The output should equal ''
            The error should equal 'error: invalid "number", expected "/^[0-9]+$/", "nope" given'
            The status should be failure
        End

        It 'strips control characters from an invalid argument'
            When run sh "${__full_script__}" number "$(printf '\033[31mX')"
            The error should equal 'error: invalid "number", expected "/^[0-9]+$/", "[31mX" given'
            The status should be failure
        End

        It 'prints backslash escapes in an argument verbatim'
            When run sh "${__full_script__}" number 'x\033[31m'
            The error should equal 'error: invalid "number", expected "/^[0-9]+$/", "x\033[31m" given'
            The status should be failure
        End

        It 'assigns an option default without evaluating it'
            When run sh "${__full_script__}" showmarker
            The output should equal 'marker:`uname`'
            The status should be success
        End

        It 'rejects a parameter name reserved for the kernel'
            When run sh "${__full_script__}" hijack uname
            The output should equal ''
            The error should equal 'error: invalid parameter name: __command__'
            The status should be failure
        End

        It 'rejects an empty command argument'
            When run sh "${__full_script__}" ''
            The error should equal 'error: "" is not a valid command'
            The status should be failure
        End

        It 'reports a terminator placed before the command'
            When run sh "${__full_script__}" -- greet
            The error should equal 'error: the command must be named before "--"'
            The status should be failure
        End
    End
End
