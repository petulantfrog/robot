---
name: "Robot Framework formatting, naming and documentation"
description: "Formatting, naming, documentation and validation rules for Robot Framework files."
applyTo: "**/*.robot,**/*.resource"
---

## Formatting

- Use 4-space indentation and at least four spaces between columns.
- Keep lines at or below 120 characters where practical.
- Split keyword calls with `...` when needed. Put the first argument on the keyword line
  and each following argument on its own continuation line.
- Use double quotes for string literals and XPath text predicates.
- End every `.robot` and `.resource` file with one newline.
- Use the section order `*** Settings ***`, `*** Variables ***`, `*** Test Cases ***`,
  `*** Keywords ***`. Use only sections relevant to the file.
- Put suite imports in this order: global resources, API or UI resources, then suite data resources.
- Two blank lines before a section heading and one blank line between keywords.

## Naming

| Element | Convention | Example |
|---|---|---|
| Keywords | Title Case, verb-first | `Microsite POST Import Contacts` |
| Test cases | Title Case behavior sentence | `Import Pending Contact And Expect 200 Response` |
| Shared variables | `${UPPER CASE}` | `${MICROSITE URL}` |
| Local variables | `${lower case}` | `${contact response}` |
| Keyword arguments | `${lower case}` | `${contact data}` |
| Loop variables | `${lower case}` | `${identifier}` |

- Use space-separated words in variable names, never underscores.
- Shared variables are declared in `*** Variables ***` or published to suite/test scope.
- Local variables use lower-case names.
- API keywords describe the microsite operation and HTTP method.
- UI keyword names describe the user behaviour, not the SeleniumLibrary call.

## Documentation

- Every suite resource or test suite has suite-level `Documentation`.
- Every reusable keyword has `[Documentation]`.
- Every test case has `[Documentation]` stating its purpose and expected result.
- Resource documentation states the resource's purpose and dependencies.
- Document keyword arguments and return values when they are not obvious:

```robot
Keyword Name
    [Documentation]    One-sentence summary.
    ...                Arguments:
    ...                - *argument name*: Description.
    ...                Returns:
    ...                - Description of the return value.
    [Arguments]    ${argument name}
```

Keep documented arguments synchronized with `[Arguments]`.

## Static validation

- Use `robot --dryrun --outputdir <temporary directory> Tests` for the full suite tree.
- Narrow a dry run to a suite directory or suite file where that is sufficient.
- Run Robocop with repository defaults when it is installed:
  `robocop check <changed files>`.
- Address introduced syntax, undefined keyword, argument-count, and documentation errors.
- The test run validates real browser and API behavior; the dry run only resolves and
  validates Robot Framework data.
