---
name: "Microsite API keywords"
description: "Request keyword shape, HTTP validation and cleanup for microsite API resources."
applyTo: "**/*API*/**"
---

## API resources

- Put microsite contacts operations in `Microsite_Contacts.resource`.
- Put microsite analytics operations in `Microsite_Analytics.resource`.
- Put shared suite setup and teardown in `API_Setup_Teardown/`.
- Put status and body mismatch validation in `Response_Validation.resource`.

## Request keywords

- Import `RequestsLibrary` and `Test_Parameters.resource` directly where needed.
- Build the endpoint before the request.
- Log the endpoint or request payload.
- Request with `expected_status=any`, then call `Validate API Response`.
- Return the response object to the caller.
- Pass `APP_API_KEY` through `&{API HEADERS}` created by `Generate API Headers`.

Example:

```robot
Microsite GET Contacts
    [Arguments]    ${expected http response}=200
    VAR    ${endpoint}    ${MICROSITE URL}/api/contacts
    ${response}=    GET    ${endpoint}
    ...    headers=${API HEADERS}
    ...    expected_status=any
    Validate API Response    payload=${endpoint}
    ...    response=${response}
    ...    expected http response=${expected http response}
    RETURN    ${response}
```

## Response validation

- Validate the actual HTTP status against the expected status.
- Include the payload or endpoint and response text in mismatch failures.
- Use `Test_Errors.resource` for shared error text.
- Verify response fields in resource-level wrapper keywords or test-template keywords.
- Do not add JSON Schema or reference-schema rules; this repository has no schema fixture system.
