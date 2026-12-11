Feature: Vocab

    Scenario: Words to verify
        When I test "Vocab"
        Then the output should contain exactly:
            """
            test.md:3:14:Nordic.Vocab:Verify your use of 'above'. This word is correct only in some contexts.
            test.md:3:24:Nordic.Vocab:Verify your use of 'assure'. This word is correct only in some contexts.
            test.md:5:26:Nordic.Vocab:Verify your use of 'he'. This word is correct only in some contexts.
            test.md:5:44:Nordic.Vocab:Verify your use of 'She'. This word is correct only in some contexts.
            test.md:5:57:Nordic.Vocab:Verify your use of 'Insure'. This word is correct only in some contexts.
            test.rst:4:14:Nordic.Vocab:Verify your use of 'above'. This word is correct only in some contexts.
            test.rst:4:24:Nordic.Vocab:Verify your use of 'assure'. This word is correct only in some contexts.
            test.rst:6:26:Nordic.Vocab:Verify your use of 'he'. This word is correct only in some contexts.
            test.rst:6:44:Nordic.Vocab:Verify your use of 'She'. This word is correct only in some contexts.
            test.rst:6:57:Nordic.Vocab:Verify your use of 'Insure'. This word is correct only in some contexts.
            """
