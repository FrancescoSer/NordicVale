Feature: Lifecycle

    Scenario: Lifecycle
        When I test "Lifecycle"
        Then the output should contain exactly:
            """
            test.md:3:45:Nordic.Lifecycle:Do not mix 'lifecycle' and 'life cycle' in the same document. Use one spelling: the upstream spelling, or your choice.
            test.rst:4:45:Nordic.Lifecycle:Do not mix 'lifecycle' and 'life cycle' in the same document. Use one spelling: the upstream spelling, or your choice.
            """
