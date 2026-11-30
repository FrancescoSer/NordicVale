Feature: NordicExtra Ordinal

    Scenario: Ordinal numbers with -ly
        When I test "NordicExtra/Ordinal"
        Then the output should contain exactly:
            """
            test.md:3:1:NordicExtra.Ordinal:Do not add -ly to an ordinal number. Use a word such as 'first', not 'Firstly'.
            test.md:3:24:NordicExtra.Ordinal:Do not add -ly to an ordinal number. Use a word such as 'first', not 'Secondly'.
            test.md:3:44:NordicExtra.Ordinal:Do not add -ly to an ordinal number. Use a word such as 'first', not 'Thirdly'.
            test.rst:4:1:NordicExtra.Ordinal:Do not add -ly to an ordinal number. Use a word such as 'first', not 'Firstly'.
            test.rst:4:24:NordicExtra.Ordinal:Do not add -ly to an ordinal number. Use a word such as 'first', not 'Secondly'.
            test.rst:4:44:NordicExtra.Ordinal:Do not add -ly to an ordinal number. Use a word such as 'first', not 'Thirdly'.
            """
