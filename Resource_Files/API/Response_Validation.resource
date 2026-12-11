*** Settings ***
Documentation    Shared response validation for microsite API request keywords.
...              Import into API resources to report status, payload, and response body on failure.

Library    RequestsLibrary
Resource    ../Global_Test_Resources/Test_Errors.resource


*** Keywords ***
Validate API Response
    [Documentation]    Validates an HTTP status code and reports the payload and response body on failure.
    ...                Arguments:
    ...                - *payload*: Request payload or endpoint.
    ...                - *response*: RequestsLibrary response object, or ${None} if no response was received.
    ...                - *expected http response*: Expected status code.
    [Arguments]    ${payload}    ${response}    ${expected http response}
    IF    $response is None
        Fail    No HTTP response received for ${payload}; the request failed before a response was returned.
    END
    IF    ${response.status_code} != ${expected http response}
        VAR    ${fail message}    Expected ${expected http response}, got ${response.status_code}.
        ...    \nPayload:\n${payload}\nResponse:\n${response.text}\n${ERROR VALUE MISMATCH}
        Fail    ${fail message}
    END
