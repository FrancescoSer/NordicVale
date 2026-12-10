Feature: NordicExtra Terms

    Scenario: MSWSG A-Z terms
        When I test "NordicExtra/Terms"
        Then the output should contain exactly:
            """
            test.md:3:13:NordicExtra.Terms:Prefer 'adapter' over 'adaptor'.
            test.md:3:35:NordicExtra.Terms:Prefer 'afterward' over 'Afterwards'.
            test.md:5:13:NordicExtra.Terms:Prefer 'antivirus' over 'anti-virus'.
            test.md:5:28:NordicExtra.Terms:Prefer 'anti-malware' over 'antimalware'.
            test.md:7:10:NordicExtra.Terms:Prefer 'appendices' over 'appendixes'.
            test.md:7:28:NordicExtra.Terms:Prefer 'chatbot' over 'chat bot'.
            test.md:7:68:NordicExtra.Terms:Prefer 'all day, every day' or 'always' over '24/7'.
            test.md:9:22:NordicExtra.Terms:Prefer 'drive C' over 'C: drive'.
            test.md:9:38:NordicExtra.Terms:Prefer 'phone' or 'mobile phone' over 'cell phone'.
            test.md:9:71:NordicExtra.Terms:Prefer 'smartphone' over 'smart phone'.
            test.md:11:5:NordicExtra.Terms:Prefer 'keystroke' over 'keypress'.
            test.md:11:39:NordicExtra.Terms:Prefer 'keystrokes' over 'keypresses'.
            test.rst:4:13:NordicExtra.Terms:Prefer 'adapter' over 'adaptor'.
            test.rst:4:35:NordicExtra.Terms:Prefer 'afterward' over 'Afterwards'.
            test.rst:6:13:NordicExtra.Terms:Prefer 'antivirus' over 'anti-virus'.
            test.rst:6:28:NordicExtra.Terms:Prefer 'anti-malware' over 'antimalware'.
            test.rst:8:10:NordicExtra.Terms:Prefer 'appendices' over 'appendixes'.
            test.rst:8:28:NordicExtra.Terms:Prefer 'chatbot' over 'chat bot'.
            test.rst:8:68:NordicExtra.Terms:Prefer 'all day, every day' or 'always' over '24/7'.
            test.rst:10:22:NordicExtra.Terms:Prefer 'drive C' over 'C: drive'.
            test.rst:10:38:NordicExtra.Terms:Prefer 'phone' or 'mobile phone' over 'cell phone'.
            test.rst:10:71:NordicExtra.Terms:Prefer 'smartphone' over 'smart phone'.
            test.rst:12:5:NordicExtra.Terms:Prefer 'keystroke' over 'keypress'.
            test.rst:12:39:NordicExtra.Terms:Prefer 'keystrokes' over 'keypresses'.
            """
