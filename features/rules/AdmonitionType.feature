Feature: AdmonitionType

    Scenario: AdmonitionType
        When I test "AdmonitionType"
        Then the output should contain exactly:
            """
            test.md:12:1:Nordic.AdmonitionType:Use a note, caution, or warning admonition, not '!!! attention'. Markdown also allows tip and important. For 'attention', use 'caution'.
            test.md:15:1:Nordic.AdmonitionType:Use a note, caution, or warning admonition, not '??? info'. Markdown also allows tip and important. For 'attention', use 'caution'.
            test.rst:7:1:Nordic.AdmonitionType:Use a note, caution, or warning admonition, not '.. tip::'. Markdown also allows tip and important. For 'attention', use 'caution'.
            test.rst:10:1:Nordic.AdmonitionType:Use a note, caution, or warning admonition, not '.. attention::'. Markdown also allows tip and important. For 'attention', use 'caution'.
            test.rst:13:1:Nordic.AdmonitionType:Use a note, caution, or warning admonition, not '.. important::'. Markdown also allows tip and important. For 'attention', use 'caution'.
            """
