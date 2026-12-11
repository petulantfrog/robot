---
name: "Robot Framework test design"
description: "Test case shape, templates, navigation and tags for this repository."
applyTo: "**/*.robot,**/*.resource"
---

## Test design

- Use `Test Template` when multiple test cases vary only by input and expected outcome.
- Test names describe the behavior in plain English.
- Each test has `[Documentation]` naming the scenario and expected result.
- Every test asserts a meaningful outcome. A status code alone is insufficient when
  the suite should verify imported or persisted data.
- The suite setup and teardown belong in `*** Settings ***`, not in each test body.
- Test bodies remain short; detail lives in keywords.

## Test template shape

```robot
Test Template    Import Microsite Contact And Verify It Is Stored

*** Test Cases ***
Import Subscribed Contact And Expect 200 Response
...    contact data=${01 TEST CONTACT}
    [Documentation]    Imports a subscribed contact and confirms it is returned by the API.
    [Teardown]    Microsite DELETE Test Data    prefix=${01 PREFIX}
```

A template argument belongs on a continuation line under the test name. Setup,
teardown, documentation, and tags remain test metadata.

## Test case shape

- Prefer one complete scenario keyword or no body under a template.
- Tests must not call SeleniumLibrary, RequestsLibrary, or low-level BuiltIn keywords
  directly. Use resource keywords for navigation, API operations, and verification.
- UI page-element suites load the page and validate one unique element in the template.
- Feature workflow tests may use one or two scenario keywords.
- Do not add navigation steps to tests whose purpose is Contacts, Analytics, or
  another feature unless the test is specifically verifying navigation.

## Tagging

- Every suite has `Test Tags` with a system area and one run level:
  `API`, `UI`, and `Smoke` or `Regression`.
- `Smoke` is fast and critical.
- `Regression` covers broader or slower behavior.
- Existing suite tags must remain consistent; add a descriptive tag only when it
  helps select a real suite subset.
- Do not introduce pipeline, environment, browser, or Azure DevOps assumptions.
- Run suites with Robot Framework filters such as `--include smokeANDcontacts`.

## Clean tests

- Do not commit commented-out tests or placeholder keyword bodies.
- Avoid tests that depend on data created by another test.
- A suite may create shared read-only data in suite setup and clean it in suite teardown.
- Verify teardown behavior after setup or partial failure.
