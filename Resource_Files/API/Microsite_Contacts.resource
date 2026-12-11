*** Settings ***
Documentation    API keywords for importing, listing, and cleaning up microsite contacts.
...              Requires API_Setup.resource to be imported by the suite before these keywords are called.

Library    RequestsLibrary
Resource    ../Global_Test_Resources/Test_Parameters.resource
Resource    Response_Validation.resource


*** Variables ***
&{API HEADERS}=    &{EMPTY}


*** Keywords ***
Microsite POST Import Contacts
    [Documentation]    Posts a list of contacts to the microsite import API and validates the response.
    ...                Arguments:
    ...                - *contact data*: List of microsite contact dictionaries.
    ...                - *expected http response*: Expected status code.
    ...                Returns:
    ...                - The API response object.
    [Arguments]    ${contact data}    ${expected http response}=200
    VAR    ${endpoint}    ${MICROSITE URL}/api/contacts/import
    VAR    ${payload}    ${contact data} on ${endpoint}
    Log    Sending POST request for contact import: ${payload}
    ${response}=    POST    ${endpoint}
    ...    json=${contact data}
    ...    headers=${API HEADERS}
    ...    expected_status=any
    Validate API Response    payload=${payload}
    ...    response=${response}
    ...    expected http response=${expected http response}
    RETURN    ${response}

Microsite GET Contacts
    [Documentation]    Retrieves microsite contacts and validates the expected status.
    ...                Arguments:
    ...                - *expected http response*: Expected status code.
    ...                Returns:
    ...                - The API response object.
    [Arguments]    ${expected http response}=200
    VAR    ${endpoint}    ${MICROSITE URL}/api/contacts
    Log    Sending GET request for contacts on ${endpoint}
    ${response}=    GET    ${endpoint}
    ...    headers=${API HEADERS}
    ...    expected_status=any
    Validate API Response    payload=${endpoint}
    ...    response=${response}
    ...    expected http response=${expected http response}
    RETURN    ${response}

Microsite DELETE Test Data
    [Documentation]    Deletes microsite test contacts and orders by their unique test-data prefix.
    ...                Arguments:
    ...                - *prefix*: Prefix used in test contact names, emails, and order fields.
    [Arguments]    ${prefix}
    VAR    ${endpoint}    ${MICROSITE URL}/api/test-cleanup/${prefix}
    Log    Sending DELETE request for microsite test data on ${endpoint}
    ${response}=    DELETE    ${endpoint}
    ...    headers=${API HEADERS}
    ...    expected_status=any
    Validate API Response    payload=${endpoint}
    ...    response=${response}
    ...    expected http response=200
