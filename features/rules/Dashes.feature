Feature: Dashes

    Scenario: Spaces around dashes
        When I test "Dashes"
        Then the output should contain exactly:
            """
            test.md:3:36:Nordic.Dashes:Remove the spaces around the dash in ' — '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            test.md:3:66:Nordic.Dashes:Remove the spaces around the dash in ' — '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            test.md:5:40:Nordic.Dashes:Remove the spaces around the dash in '— '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            test.md:9:15:Nordic.Dashes:Remove the spaces around the dash in ' – '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            test.rst:4:36:Nordic.Dashes:Remove the spaces around the dash in ' — '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            test.rst:4:66:Nordic.Dashes:Remove the spaces around the dash in ' — '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            test.rst:6:40:Nordic.Dashes:Remove the spaces around the dash in '— '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            test.rst:10:15:Nordic.Dashes:Remove the spaces around the dash in ' – '. To separate a list term from its definition, use a spaced en dash (–) before a capitalized definition.
            """
