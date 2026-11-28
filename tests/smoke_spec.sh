Describe 'generated scripts'
  It 'greets with a positional parameter'
    When run script ../build/demo.sh hello World
    The status should be success
    The output should eq 'Hello, World !'
  End

  It 'runs a command with an option'
    When run script ../build/demo.sh fizzbuzz --limit 5
    The status should be success
    The output should eq "$(printf '1\n2\nFizz\n4\nBuzz')"
  End

  It 'prints generated help'
    When run script ../build/demo.sh help
    The status should be success
    The output should include 'TangoMan Shoe Demo'
    The output should include 'Usage:'
  End

  It 'reports an invalid command'
    When run script ../build/demo.sh does-not-exist
    The status should be failure
    The stderr should include 'is not a valid command'
  End
End
