Feature: NordicExtra Vocab

    Scenario: MSWSG words to verify
        When I test "NordicExtra/Vocab"
        Then the output should contain exactly:
            """
            test.md:3:14:NordicExtra.Vocab:Verify your use of 'accessible'. This word is correct only in some contexts.
            test.md:3:38:NordicExtra.Vocab:Verify your use of 'actionable'. This word is correct only in some contexts.
            test.md:5:15:NordicExtra.Vocab:Verify your use of 'against'. This word is correct only in some contexts.
            test.md:5:41:NordicExtra.Vocab:Verify your use of 'alarm'. This word is correct only in some contexts.
            test.md:5:63:NordicExtra.Vocab:Verify your use of 'alert'. This word is correct only in some contexts.
            test.md:5:77:NordicExtra.Vocab:Verify your use of 'alias'. This word is correct only in some contexts.
            test.md:7:6:NordicExtra.Vocab:Verify your use of 'and/or'. This word is correct only in some contexts.
            test.md:7:35:NordicExtra.Vocab:Verify your use of 'as well as'. This word is correct only in some contexts.
            test.md:9:1:NordicExtra.Vocab:Verify your use of 'Author'. This word is correct only in some contexts.
            test.md:9:20:NordicExtra.Vocab:Verify your use of 'avg'. This word is correct only in some contexts.
            test.md:9:46:NordicExtra.Vocab:Verify your use of 'beta'. This word is correct only in some contexts.
            test.rst:4:14:NordicExtra.Vocab:Verify your use of 'accessible'. This word is correct only in some contexts.
            test.rst:4:38:NordicExtra.Vocab:Verify your use of 'actionable'. This word is correct only in some contexts.
            test.rst:6:15:NordicExtra.Vocab:Verify your use of 'against'. This word is correct only in some contexts.
            test.rst:6:41:NordicExtra.Vocab:Verify your use of 'alarm'. This word is correct only in some contexts.
            test.rst:6:63:NordicExtra.Vocab:Verify your use of 'alert'. This word is correct only in some contexts.
            test.rst:6:77:NordicExtra.Vocab:Verify your use of 'alias'. This word is correct only in some contexts.
            test.rst:8:6:NordicExtra.Vocab:Verify your use of 'and/or'. This word is correct only in some contexts.
            test.rst:8:35:NordicExtra.Vocab:Verify your use of 'as well as'. This word is correct only in some contexts.
            test.rst:10:1:NordicExtra.Vocab:Verify your use of 'Author'. This word is correct only in some contexts.
            test.rst:10:20:NordicExtra.Vocab:Verify your use of 'avg'. This word is correct only in some contexts.
            test.rst:10:46:NordicExtra.Vocab:Verify your use of 'beta'. This word is correct only in some contexts.
            """
