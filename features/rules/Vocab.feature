Feature: Vocab

    Scenario: Words to verify
        When I test "Vocab"
        Then the output should contain exactly:
            """
            test.md:3:9:Nordic.Vocab:Verify your use of 'code above'. This word is correct only in some contexts.
            test.md:3:24:Nordic.Vocab:Verify your use of 'assure'. This word is correct only in some contexts.
            test.md:5:26:Nordic.Vocab:Verify your use of 'he'. This word is correct only in some contexts.
            test.md:5:44:Nordic.Vocab:Verify your use of 'She'. This word is correct only in some contexts.
            test.md:5:57:Nordic.Vocab:Verify your use of 'Insure'. This word is correct only in some contexts.
            test.md:9:12:Nordic.Vocab:Verify your use of 'listed above'. This word is correct only in some contexts.
            test.md:9:37:Nordic.Vocab:Verify your use of 'See below'. This word is correct only in some contexts.
            test.md:9:71:Nordic.Vocab:Verify your use of 'table below'. This word is correct only in some contexts.
            test.md:11:5:Nordic.Vocab:Verify your use of 'preceding section'. This word is correct only in some contexts.
            test.rst:4:9:Nordic.Vocab:Verify your use of 'code above'. This word is correct only in some contexts.
            test.rst:4:24:Nordic.Vocab:Verify your use of 'assure'. This word is correct only in some contexts.
            test.rst:6:26:Nordic.Vocab:Verify your use of 'he'. This word is correct only in some contexts.
            test.rst:6:44:Nordic.Vocab:Verify your use of 'She'. This word is correct only in some contexts.
            test.rst:6:57:Nordic.Vocab:Verify your use of 'Insure'. This word is correct only in some contexts.
            test.rst:10:12:Nordic.Vocab:Verify your use of 'listed above'. This word is correct only in some contexts.
            test.rst:10:37:Nordic.Vocab:Verify your use of 'See below'. This word is correct only in some contexts.
            test.rst:10:71:Nordic.Vocab:Verify your use of 'table below'. This word is correct only in some contexts.
            test.rst:12:5:Nordic.Vocab:Verify your use of 'preceding section'. This word is correct only in some contexts.
            """
