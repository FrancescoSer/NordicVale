# Changelog

All rules link to the page of the [Nordic TechDocs Style Guide](https://nordicplayground.github.io/techdocs-style-guide/) they enforce, and quote it in a `# Source:` comment. The line numbers below refer to guide release 1.0.2.

## 2.0.0 (unreleased)

Version 2.0.0 is the first release based on the Nordic TechDocs Style Guide. It is not compatible with the 1.x releases, which implemented the Microsoft Writing Style Guide (MSWSG). It requires Vale 3.31.0 or later.

This release has two parts:

- The update of the existing rules to match the guide.
- The new rules and fixes from the gap analysis.

### New rules

These rules come from tier 1 of the gap analysis. Each has a Markdown and a reStructuredText fixture, and was run over the guide and over the nRF Connect SDK documentation (`nrf/doc/nrf`, v3.1.0).

| Rule | Level | Source |
|:---|:---|:---|
| `AdmonitionType` | warning | `content-structure/notes-cautions-tips.md:5` |
| `AltText` | warning | `writing-tips/accessibility.md:71` |
| `AmericanSpelling` | error | `grammar/index.md:7` |
| `Apostrophes` | error | `punctuation/apostrophes.md:24-31` |
| `CodeFormatting` | warning | `punctuation/quotation-marks.md:27-28` |
| `ColonMisuse` | warning | `punctuation/colons.md:24-28` |
| `CompoundNumbers` | error | `numbers.md:73` |
| `Condescending` | warning | `writing-tips/bias-free-communication.md:77-185` |
| `ContractionsAvoid` | warning | `writing-tips/index.md:99-107`, `grammar/index.md:75-81` |
| `CulturallySensitive` | warning | `writing-tips/bias-free-communication.md:62-68` |
| `Exclamation` | warning | `punctuation/exclamation-points.md:3` |
| `FromRange` | error | `numbers.md:140` |
| `HeadingCodeOnly` | warning | `content-structure/headings.md:45-55` |
| `HeadingDepth` | warning | `content-structure/headings.md:70` |
| `HeadingPeriod` | error | `content-structure/headings.md:99` |
| `HeadingVersus` | warning | `content-structure/headings.md:104` |
| `HexPrefix` | error | `capitalization.md:150-154` |
| `Idioms` | warning | `writing-tips/internationalization.md:16-31` |
| `InformalAbbreviations` | warning | `acronyms.md:184-194` |
| `LeadingZero` | error | `numbers.md:97` |
| `Lifecycle` | warning | `glossary.md:474` |
| `LinkText` | warning | `content-structure/links.md:167` |
| `MonthYearComma` | error | `punctuation/commas.md:33` |
| `NonEnglish` | warning | `grammar/index.md:9` |
| `NumberWithUnit` | error | `units-of-measurement.md:31` |
| `PrintReferences` | warning | `writing-tips/online-writing.md:147-154` |
| `PriorReading` | warning | `writing-tips/online-context.md:27-34` |
| `Shall` | warning | `writing-tips/jargon.md:95`, `:101-108` |
| `Slang` | warning | `writing-tips/internationalization.md:42-51` |
| `TableNotes` | warning | `content-structure/tables.md:26` |
| `TrademarkSymbols` | error | `trademarks.md:70-73` |

Changes from the prototypes in the gap analysis:

- `CodeFormatting`: a `.. code-block:: C++` body is no longer linted (see Configuration).
- `HeadingDepth`: checks `h5` and `h6`, so it works in reStructuredText, where headings render one level up. In reStructuredText it flags from the sixth level.
- `Idioms` and `AdmonitionType`: the messages are reworded so the quotation marks render correctly.
- `InformalAbbreviations`: does not flag `DB` after an nRF part number (`nRF21540 DB` is a development board).
- `Slang`: does not flag `cool-down`.
- `TrademarkSymbols`: does not flag a sentence about the symbol (`First use has ®`), and the alert covers the whole word.

### Removed

- `HeadingDepthRst`. From Vale 3.31.0, `HeadingDepth` checks reStructuredText too. The `Nordic.HeadingDepthRst = NO` setting has no effect any more: remove it from your `.vale.ini`.
- `CommaThen`. The guide allows a comma before *then* in a sequence of actions (techdocs-style-guide PR #32), and a rule based on words cannot tell a sequence of actions from two joined independent clauses.
- `HeadingColons`. It asked for a capital after a colon in a heading, which the guide now asks for only for a proper noun or a complete sentence (techdocs-style-guide PR #33). `Headings` checks the word after the colon instead.

### Removed from Nordic (moved to NordicExtra)

Nordic is backed by the Nordic guide only. These are now in the separate `NordicExtra` style, released as `NordicExtra.zip`:

- `Avoid`, `OtherSubstitutions`, and `Contractions`.
- The MSWSG-only entries of `Terms` (such as `adaptor`, `cell phone`, `24/7`), `Vocab` (such as `alert`, `beta`, `and/or`), and `Ordinal` (`firstly`, `secondly`).
- `check-sources.py` fails if a Nordic rule cites `source: MSWSG` or has no `# Source:` line.

### Changes to existing rules

- `HeadingDepth`: the four levels are below the page title (techdocs-style-guide PR #34). The rule now fires from an `h6` in both formats: `######` in Markdown, and the sixth heading style in reStructuredText. From Vale 3.31.0, the title of a reStructuredText page is an `h1`, as in Markdown.
- `Headings`: a word after a colon is no longer treated as a first word. It takes a capital only if it is a proper noun (capitalization.md:48), so "Appendix A: hardware reference" passes and "Setup: Reference scripts" is flagged. Appendix, Figure, Section, and Table with an identifier, such as "Appendix A", are not flagged (capitalization.md:59).
- `Accessibility`: flags `able-bodied` and `non-disabled` again. The guide does not cover them, but the [MSWSG accessibility terms](https://learn.microsoft.com/en-us/style-guide/a-z-word-list-term-collections/term-collections/accessibility-terms) still list them as terms to avoid. They are tagged `# source: MSWSG`.
- `Adverbs`: adds `actually` (`writing-tips/scannable-writing.md:156`) and `basically`.
- `Contractions`: the forms the guide prohibits moved to `ContractionsAvoid`: `ain't`, `here's`, `how's`, `it's`, `mightn't`, `mustn't`, `needn't`, `shan't`, `that's`, `there's`, `what's`, `when's`, `where's`, `who's`, `gonna`, `gotta`, and `wanna`. `Contractions` stays a suggestion, because the guide says to use contractions carefully, not to avoid them.
- `FirstPerson`: does not flag `My` in the product name Find My Device.
- `Foreign`: no longer checks headings, where the guide requires `vs.` (`content-structure/headings.md:104`). `HeadingVersus` checks headings.
- `Glossary`: does not flag a Jira issue key such as `NCSDK-12345` as an abbreviation of nRF Connect SDK.
- `HeadingPunctuation`: no longer flags a period. `HeadingPeriod` (error) does.
- `URLFormat`: no longer flags `click here`. `LinkText` does.
- `Wordiness`: adds `in the process of`, color, size, and shape phrases (`red in color`, `10 MB in size`, `round in shape`), `serves as a means of`, `it is possible to`, `it should be noted that`, `it is important to note that`, `it is important to mention that`, `it is recommended that you`, and `the fact that` (not after `due to`, `despite`, `in spite of`, `because of`, `based on`, or `matter of`). `with regard to` now suggests `about` (`writing-tips/jargon.md:93`).

False positives fixed after a run over the nRF Connect SDK documentation (`main`, November 2026). Each fix has a fixture:

- `AdmonitionType`: Markdown also allows `tip` and `important`. reStructuredText allows only `note`, `caution`, and `warning`, as the guide says. This is a project decision; the guide site itself uses `!!! tip`.
- `Acronyms`: rewritten as a `script` rule that follows the first-use rule (`acronyms.md:12-14`). It flags only the first use of each acronym on a page, and only when that use is not the spelled-out form `Full Name (ACRONYM)`. The `conditional` rule flagged every use, and accepted a definition anywhere on the page, even after the first use. On the nRF Connect SDK documentation, the alerts go from 13,845 to 3,406. The rule no longer reads headings (`HeadingAcronyms` checks them) or tables. The definition can also be `Full Name (Other or ACRONYM)` or `Full Name (ACRONYM, ...)`.
- `Acronyms`: does not take the project key of a Jira issue key for an acronym when the key is followed by a colon (`NCSDK-34745: Title`) or is in parentheses (`(NCSDK-34745)`). An identifier such as `SHA-256` is still checked. An acronym that a `:term:` role defines, such as ``:term:`Human Interface Device (HID)` ``, now counts as defined.
- `CodeFormatting`: does not check image alt text, which cannot contain code formatting.
- `DateOrder`: does not flag a list of values such as `32/48/64`. The day and the month must be 1 to 31.
- `Ellipses`: does not flag an ellipsis inside parentheses or brackets, such as `FOO(...)` or `[a, b, ...]`. The guide allows an ellipsis for omitted code.
- `Glossary`: does not flag `NRF` or `nrf` in a Jira issue key (`NRF91-989`), a macro (`NRF70_ANT_GAIN_2G`), or the value of a command-line option (`--family nrf53`).
- `GlossaryPreferred`: does not flag `Power-fail comparator` with a capital letter at the start of a sentence or a table cell.
- `HeadingAcronyms` and `Headings`: do not flag the product name IronSide TE or IronSide in headings. `Headings` also accepts Trusted Execution, as in IronSide Trusted Execution, and the product name IronSide Integration Kit. This is a project decision; the guide does not list IronSide TE yet.
- `Acronyms`, `HeadingAcronyms`, and `Headings`: do not flag the product names IronSide DFU, PSA Crypto, and PSA Attestation, or the peripheral name CRACEN. Another use of DFU or PSA, such as `PSA key`, is still checked. This is a project decision.
- `HeadingAcronyms`: do not flag AES, ID, OS, OTA, and UUID in headings, for example "Client ID" or "Preparing an OTA update". Embedded developers know these acronyms. This is a project decision.
- `HeadingAcronyms`: do not flag UART in headings, as in the guide's example heading `Using the UART` (`content-structure/headings.md:64`), or the IronSide TE debug terms ADAC and AUTHOP (project decision). A definition in parentheses, such as `(UART)`, is still flagged.
- `Acronyms`: do not flag the acronyms that are standard in embedded development: GPIO, UART, SPI, TWI, PWM, ADC, DMA, and RTC (`acronyms.md:25`, guide main branch). Also do not flag ISR, MPU, SRAM, RTOS, NVIC, LDO, and NVM. This is a project decision.
- `GlossaryPreferred`: do not flag "lifecycle", the term that the Arm and PSA specifications use, for example "lifecycle state". "life-cycle" is still flagged, and so is "Lifecycle" in the middle of a sentence, except in the PSA terms "PRoT Security Lifecycle", "Debug Lifecycle state", "Root of Trust Lifecycle state", and "RECOVERABLE_PSA_ROT_DEBUG Lifecycle state". This is a project decision.
- `Lifecycle`: new rule. "lifecycle" and "life cycle" are both allowed, but not in the same document (glossary.md:474). Vale checks one file at a time, so the rule cannot check a whole documentation set.
- `Headings`: do not treat a section number at the start of a heading, such as `1 Introduction`, `4. Programming flow`, or `3.2.1 Adding data`, as the first word. One pattern covers single and dotted numbers.
- `Acronyms`: check an acronym joined to other capitals by hyphens as one term, for example CTRL-AP, so that "control access port (CTRL-AP)" counts as a definition. Do not check terms with a number part, such as SHA-256, ML-DSA-65, or EUI-64, which are algorithm and standard names.
- `Wordiness`: do not suggest "remove" for "extract", which is the technical term in "extract the public key" and in HKDF-Extract.
- `Headings`: do not flag Authenticated Debug Access Control, the name of the Arm protocol (Arm DEN 0101). This is a project decision.
- `Headings`: do not flag the SEGGER product name J-Link Commander.
- `Glossary`: flags hyphenated *bare-metal* only as the name of the nRF Connect SDK Bare Metal option, such as "bare-metal option". As an adjective, *bare-metal* is the technical term for code that runs without an operating system, as in "a bare-metal toolchain". *baremetal* is still flagged. This is a project decision.
- `Vocab`: flags *above* and *below* only where they point to other content, such as `the code above`, `described below`, or `see above` (cross-references.md:120). `the RAM above 0x20008000` and `a priority above every thread` are not flagged. Also flags *preceding* before a word such as section, table, or example.
- `Passive`: allows a capitalized participle, which names a state (`is Locked`, `is Decommissioned`), and the adjectives `unaffected`, `unchanged`, `unrelated`, and `unsupported`.
- `Acronyms`: does not check an acronym followed by a number, such as ISO 8601, Arm DEN 0101, PKCS#8, or STAGE 0. A later use without the number is checked. Does not flag AUTHOP, GNU, GNOME, RISC-V, and QCBOR, which are never spelled out (project decision). A list entry that starts with the acronym, such as `* APP-RAM: The non-secure RAM`, defines it. From Vale 3.31.0, the rule also reads table cells, which Vale adds to the summary scope, so an acronym that a table uses before the text defines it is flagged.
- `Wordiness`: does not suggest `also` for `in addition to`, which is a preposition.
- `Hyphens`: does not flag `multi-part`, the spelling of the PSA Certified Crypto API, for example "multi-part operation". This is a project decision.
- `Hyphens`: does not flag a `re-` word that means something else without the hyphen, such as `re-sign` (resign) or `re-cover` (recover). The guide allows a hyphen to prevent ambiguity.
- `InformalAbbreviations`: does not flag the name of the Repo tool.
- `InformalAbbreviations`: does not flag `FW`, `HW`, or `SW` in a hyphenated acronym, such as `SW-DP` (Serial Wire Debug Port).
- `OxfordComma`: does not flag a series that starts with `for example`, `including`, `such as`, or a similar phrase as the last item of another series. It flags a series that follows such a phrase. It does not flag `X, Y or not` or two adverbs that end in `-ly`.
- `Plurals`: does not flag an uppercase `(S)`, as in the protocol names `HTTP(S)` and `CoAP(S)`.
- `Quotes`: the message also says to use code formatting for a quoted command, file name, path, API call, or system output (`punctuation/quotation-marks.md:27-28`).
- `RangeTime`: does not flag a spaced hyphen between two values with different units, which is a list separator (`2.4 GHz - 940 ms`).
- `RangeTime`: does not flag a NIST Special Publication number after `SP`, such as `SP 800-38A`, where the trailing letter is part of the ID and not the unit A (ampere).
- `Terms`: does not flag `jlink` as the value of a command-line option (`--traits jlink`).
- `Terms`: no longer rewrites `KB` (1024 bytes) or `kb` (1000 bits) to `kB`. This follows the guide update in techdocs-style-guide PR #29, which allows kB, KB, and KiB when they match the value. Rules for byte units follow when the guide releases the update.
- `We`: does not flag `us` as the microsecond unit (`600 us`, `(us)`).

`Acronyms` does not exempt GPIO, UART, SPI, PWM, ADC, DMA, RTC, or TWI. `acronyms.md:207-210` says to spell out technical terms such as GPIO, UART, and SPI on first use on each page. A list of well-known acronyms that do not need spelling out has been proposed to the guide owners.

### Configuration

- `.vale.ini` `[*.md]` `TokenIgnores`: skips `</br>`, which is not a valid HTML tag. Vale dropped it and joined the text on either side, so `Spacing` flagged table cells such as `16 bits.</br>It`. The style guide has 5 of them.
- `.vale.ini` `[*.rst]` `TokenIgnores`: skips a `code-block`, `code`, or `sourcecode` directive whose language contains `+` or `#`, such as `C++`. Vale only recognizes code directives whose language matches `[\w-]+`, so it linted the body of these blocks as prose. The nRF Connect SDK documentation has 58 of them.
- `.vale.ini` `[sphinx]`: `CodeDirectives` lists `msc`, `uml`, `plantuml`, `ncs-include`, `table-from-rows`, `options-from-kconfig`, `manifest-revisions-table`, `nrfutil-command`, `page-filter`, `version-filter`, and `doxygengroup`. Vale lints the body of a directive that docutils does not know as prose, unless it is listed here.
- `.vale.ini` `[*.rst]` `TokenIgnores`: lints the text of the `:term:` role. The reader sees it, and it can define an acronym, as in ``:term:`Human Interface Device (HID)` ``. The other roles are still skipped.
- `meta.json`: requires Vale 3.31.0 or later.

### Tools, tests, and continuous integration

- `scripts/check-sources.py`: checks that every `link:` anchor and every `# Source:` quote still matches the guide, and regenerates `coverage/nordic-guide.yml` with `--write-coverage`.
- CI runs `check-sources.py` against the guide release set in `.github/workflows/main.yml`.
- CI tests Vale 3.31.0. Both jobs download the binary from the Vale release and check it against the release checksums. The `vale` package on PyPI has no 3.31.0 release.
- `scripts/gen-vocab.py`: writes the spelling vocabulary `config/vocabularies/Nordic/accept.txt` (18 words) from `glossary.md` and `product-names.md`. CI checks that it is up to date. The spelling rule stays disabled: it gives 3,126 suggestions on the nRF Connect SDK documentation, even with the vocabulary.
- 67 Nordic rules, each with a cucumber feature, a Markdown fixture, and a reStructuredText fixture.
- The `Glossary` reStructuredText fixture has a case with the 39 roles that the nRF Connect SDK documentation uses most, such as `:kconfig:option:`, `:zephyr:board:`, and `:guilabel:`. It checks that `TokenIgnores` skips each of them, and that it does not skip `:term:`.
- README: install Vale 3.31.0 or later from the standalone binary or the npm package `@vale-cli/vale`, not the snap build or PyPI; describe the reStructuredText settings, the rule pairs, the levels, and the source check.

### Update to match the guide (commit `0ef70e3`)

Every rule was checked against guide release 1.0.2. Entries from MSWSG word lists that apply a Nordic principle are tagged `# List origin: MSWSG`. Rules and entries that the guide does not back are in `NordicExtra`. Messages have no contractions. Rules lint both Markdown and reStructuredText.

Level changes:

| Rule | Before | After | Why |
|:---|:---|:---|:---|
| `Contractions` | error | suggestion | The guide says to use contractions carefully, not to avoid them. |
| `DateOrder` | error | warning | The guide allows a numeric format that is specified for the audience. |
| `GeneralURL` | warning | suggestion | The guide limits it to content for a general audience. |
| `OtherSubstitutions` | error | warning | `may` can mean `might` or `can`. |
| `Adverbs` | warning | suggestion | A judgment call. |
| `Accessibility` | suggestion | warning | The guide says to avoid these terms. |
| `URLFormat` | suggestion | warning | The guide prescribes `URL of`, not `URL for`. |
| `Suspended` | warning | error | The guide says not to use a hyphen by itself in suspended form. |
| `SentenceLength` | 30 words | 25 words | `grammar/sentence-structure.md` |

New rules:

- `Glossary` (error): prohibited terms from `glossary.md` and `product-names.md`, such as `BLE`, `NCS`, and `SPM`.
- `GlossaryPreferred` (warning): restricted terms and spellings from the same pages.

Per rule:

- `Accessibility`: narrower patterns (`disabled people`, not `disabled`), and adds `deaf-mute`, `special needs`, and `hearing-impaired` variants.
- `Acronyms`: definitions can contain symbols and lowercase words; the exceptions are limited to the guide's universally recognized acronyms and dictionary acronyms.
- `Adverbs`: adds `easy`, `just`, `obviously`, and `simply`.
- `Avoid`: removes `and so on`, which the guide recommends.
- `Auto.yml_ignored`: merged into `Hyphens`.
- `Dashes`, `DateFormat`, `DateNumbers`, `Ellipses`, `Negative`, `Plurals`, `Quotes`, `Semicolon`, `Spacing`: regex fixes, such as unmatched month names in `DateFormat`.
- `FirstPerson` and `We`: case-sensitive, so a lowercase `i` (a loop counter) and `US` do not match. `We recommend` is allowed.
- `Foreign`: adds `et al.` and `vs`.
- `Gender`: adds `his/her`, `(s)he`, and the `he or she` forms.
- `GenderBias`: fixes a typo in `doormen`, and updates the replacements.
- `HeadingAcronyms`: flags acronym definitions in headings, and does not flag part numbers such as BH1749 or CC3XX.
- `HeadingPunctuation`: adds `:`, `;`, and `,`.
- `Headings`: the exception list keeps only Nordic terms.
- `OtherSubstitutions`: `may` suggests `might` or `can`.
- `OxfordComma`: fewer false positives on phrases that are not lists.
- `Passive`: allows `based`, `located`, `required`, and `supported`.
- `Percentages`: fixes the `[a-zA-z]` range.
- `RangeTime`: no greedy matches across a line.
- `Terms` and `Wordiness`: updated from the guide, with the MSWSG-only entries tagged.
- `AMPM.yml_ignored` and `Units.yml_ignored`: stay disabled until the guide resolves its conflicts on these topics.
