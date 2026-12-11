---
name: "Robot Framework keywords and control structures"
description: "Control structures, keyword placement and keyword design."
applyTo: "**/*.robot,**/*.resource"
---

## Control structures

- Use modern Robot syntax: `IF/ELSE/END`, `FOR`, `TRY/EXCEPT/END`, `VAR`, and `RETURN`.
- Use `VAR` for direct assignments and `${var}=    Keyword` for keyword return values.
- Use `${_}` for an unused loop value.
- Keep control blocks shallow and use them only when the condition affects behavior.
- Use `$variable` for bare Python objects in identity and truthiness checks:
  `IF    $expected_error is None`.
- Do not swallow unexpected exceptions. Match only the expected error pattern in
  `TRY/EXCEPT/END`.

## Keyword design

- Reuse an existing keyword before adding one. Search the matching API/UI resource,
  shared navigation, browser, login, and validation resources.
- Keep each keyword focused on one behavior.
- Avoid wrappers that only rename another keyword.
- Maximum 5 arguments. Split the behavior or pass one dictionary when more arguments
  are genuinely required.
- Add optional arguments only when an existing or documented caller uses the branch.
- One complete scenario in a test resource can contain setup, action, and verification.
- API request keywords should return the response so callers can inspect the body.

## Placement

| Reuse | Location |
|---|---|
| One suite | Matching file in `Resource_Files/Test_Resources/` |
| Microsite contacts API | `Resource_Files/API/Microsite_Contacts.resource` |
| Microsite analytics API | `Resource_Files/API/Microsite_Analytics.resource` |
| Shared API setup or teardown | `Resource_Files/API/API_Setup_Teardown/` |
| API response validation | `Resource_Files/API/Response_Validation.resource` |
| Shared UI navigation or input | `Resource_Files/UI/Global_UI/UI_Navigation.resource` |
| Browser lifecycle | `Resource_Files/Global_Test_Resources/Browser.resource` |
| Login | `Resource_Files/Login/Login.resource` |
| One UI feature area | Matching `*_Actions.resource` |
| Selectors | Matching `*_Components.resource` |

`*_Components.resource` files contain selector variables only.

## Nesting

- Prefer a direct, readable call sequence for short keywords.
- Extract a helper only when it improves readability, isolates a reusable behavior,
  or keeps a keyword within practical Robocop limits.
- Order entry-point keywords before helpers they call.
- When a scenario is repeated in more than one suite, extract it according to the
  reuse table instead of copying it.
