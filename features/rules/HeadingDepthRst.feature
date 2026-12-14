Feature: HeadingDepthRst

    Scenario: HeadingDepthRst
        When I test "HeadingDepthRst"
        Then the output should contain exactly:
            """
            test.rst:16:1:Nordic.HeadingDepthRst:Use a maximum of four heading levels. Restructure the content instead of adding a fifth level.
            """
