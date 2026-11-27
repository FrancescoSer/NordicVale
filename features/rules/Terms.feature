Feature: Terms

    Scenario: Nordic terms and byte units
        When I test "Terms"
        Then the output should contain exactly:
            """
            test.md:3:5:Nordic.Terms:Prefer 'a URL' over 'an URL'.
            test.md:5:17:Nordic.Terms:Prefer 'kB' over 'kb'.
            test.md:5:25:Nordic.Terms:Prefer 'kB' over 'KB'.
            test.md:5:118:Nordic.Terms:Prefer 'MB' over 'mb'.
            test.md:7:41:Nordic.Terms:Prefer 'Gbps' over 'gbps'.
            test.md:9:13:Nordic.Terms:Prefer 'J-Link' over 'jlink'.
            test.md:11:19:Nordic.Terms:Prefer 'timeout' over 'time-out'.
            test.rst:4:5:Nordic.Terms:Prefer 'a URL' over 'an URL'.
            test.rst:6:17:Nordic.Terms:Prefer 'kB' over 'kb'.
            test.rst:6:25:Nordic.Terms:Prefer 'kB' over 'KB'.
            test.rst:6:118:Nordic.Terms:Prefer 'MB' over 'mb'.
            test.rst:8:41:Nordic.Terms:Prefer 'Gbps' over 'gbps'.
            test.rst:10:13:Nordic.Terms:Prefer 'J-Link' over 'jlink'.
            test.rst:12:19:Nordic.Terms:Prefer 'timeout' over 'time-out'.
            """
