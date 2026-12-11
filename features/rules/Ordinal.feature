Feature: Ordinal

    Scenario: Ordinal in Markdown and reStructuredText
        When I test "Ordinal"
        Then the output should contain exactly:
            """
            test.md:3:13:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '1st'.
            test.md:3:26:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '2nd'.
            test.md:3:39:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '3rd'.
            test.md:3:56:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '21st'.
            test.rst:4:13:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '1st'.
            test.rst:4:26:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '2nd'.
            test.rst:4:39:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '3rd'.
            test.rst:4:56:Nordic.Ordinal:Spell out ordinal numbers. Use a word such as 'first', not '21st'.
            """
