Feature: Quotes

    Scenario: Commas and periods outside quotation marks
        When I test "Quotes"
        Then the output should contain exactly:
            """
            test.md:3:10:Nordic.Quotes:Put commas and periods inside the quotation marks. If the quoted text is a command, file name, path, API call, or system output, use code formatting instead.
            test.md:5:5:Nordic.Quotes:Put commas and periods inside the quotation marks. If the quoted text is a command, file name, path, API call, or system output, use code formatting instead.
            test.rst:4:10:Nordic.Quotes:Put commas and periods inside the quotation marks. If the quoted text is a command, file name, path, API call, or system output, use code formatting instead.
            test.rst:6:5:Nordic.Quotes:Put commas and periods inside the quotation marks. If the quoted text is a command, file name, path, API call, or system output, use code formatting instead.
            """
