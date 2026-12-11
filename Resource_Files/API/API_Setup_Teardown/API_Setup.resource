*** Settings ***
Documentation    Microsite API and UI suite setup keywords.
...              Generates the suite API headers and creates the HTTP session used by API calls.

Library    Collections
Library    OperatingSystem
Library    RequestsLibrary
Resource    ../../Global_Test_Resources/Test_Parameters.resource
Resource    ../../Login/Login.resource


*** Keywords ***
Generate API Headers
    [Documentation]    Creates API headers and an HTTP session for use by a test suite.
    ${api key}=    Get Environment Variable    APP_API_KEY    default=${EMPTY}
    Should Not Be Empty    ${api key}    msg=Set APP_API_KEY before running microsite tests.
    VAR    &{API HEADERS}    X-API-Key=${api key}    scope=SUITE    # robocop: off=VAR05
    ${api request timeout}=    Convert To Number    ${API REQUEST TIMEOUT}
    Create Session    microsite    ${MICROSITE URL}    headers=${API HEADERS}
    ...    timeout=${api request timeout}
    ...    max_retries=0

Login To Microsite And Generate API Headers
    [Documentation]    Signs in to the microsite and generates suite API headers for UI suite cleanup.
    Login To Microsite
    Generate API Headers
