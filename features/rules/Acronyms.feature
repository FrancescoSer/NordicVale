Feature: Acronyms

    Scenario: Acronyms not spelled out on first use
        When I test "Acronyms"
        Then the output should contain exactly:
            """
            test.md:9:1:Nordic.Acronyms:Spell out 'DAFB' on its first use on the page, with the acronym in parentheses.
            test.md:9:35:Nordic.Acronyms:Spell out 'HFXO' on its first use on the page, with the acronym in parentheses.
            test.md:23:1:Nordic.Acronyms:Spell out 'PDM' on its first use on the page, with the acronym in parentheses.
            test.md:31:90:Nordic.Acronyms:Spell out 'PSA' on its first use on the page, with the acronym in parentheses.
            test.md:35:1:Nordic.Acronyms:Spell out 'DEMO-AP' on its first use on the page, with the acronym in parentheses.
            test.rst:10:1:Nordic.Acronyms:Spell out 'DAFB' on its first use on the page, with the acronym in parentheses.
            test.rst:10:35:Nordic.Acronyms:Spell out 'HFXO' on its first use on the page, with the acronym in parentheses.
            test.rst:28:1:Nordic.Acronyms:Spell out 'PDM' on its first use on the page, with the acronym in parentheses.
            test.rst:37:90:Nordic.Acronyms:Spell out 'PSA' on its first use on the page, with the acronym in parentheses.
            test.rst:41:1:Nordic.Acronyms:Spell out 'DEMO-AP' on its first use on the page, with the acronym in parentheses.
            """
