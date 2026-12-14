Feature: Headings

    Scenario: Sentence-style capitalization in headings
        When I test "Headings"
        Then the output should contain exactly:
            """
            test.md:1:3:Nordic.Headings:'This is a Heading' should use sentence-style capitalization.
            test.md:13:4:Nordic.Headings:'Install Docker' should use sentence-style capitalization.
            test.md:41:4:Nordic.Headings:'4 Programming Flow' should use sentence-style capitalization.
            test.md:51:4:Nordic.Headings:'Setup: Reference scripts' should use sentence-style capitalization.
            test.md:59:4:Nordic.Headings:'3.2 Adding Data' should use sentence-style capitalization.
            test.rst:1:1:Nordic.Headings:'This is a Heading' should use sentence-style capitalization.
            test.rst:19:1:Nordic.Headings:'Install Docker' should use sentence-style capitalization.
            test.rst:61:1:Nordic.Headings:'4 Programming Flow' should use sentence-style capitalization.
            test.rst:77:1:Nordic.Headings:'Setup: Reference scripts' should use sentence-style capitalization.
            test.rst:89:1:Nordic.Headings:'3.2 Adding Data' should use sentence-style capitalization.
            """
