*** Settings ***
Documentation    Login keywords for the Microsite test application.
...              Reads the app username and password from the process environment.

Library    OperatingSystem
Library    SeleniumLibrary
Resource    ../Global_Test_Resources/Test_Parameters.resource
Resource    ../Global_Test_Resources/Test_Errors.resource
Resource    ../UI/Global_UI/UI_Shared_Components.resource


*** Keywords ***
Login To Microsite
    [Documentation]    Opens the contacts page, signs in, and verifies the authenticated app shell.
    ${username}=    Get Environment Variable    ASSISTANT_USERNAME    default=${EMPTY}
    ${password}=    Get Environment Variable    ASSISTANT_PASSWORD    default=${EMPTY}
    Should Not Be Empty    ${username}    msg=Set ASSISTANT_USERNAME before running microsite UI tests.
    Should Not Be Empty    ${password}    msg=Set ASSISTANT_PASSWORD before running microsite UI tests.
    Open Microsite Login Page
    Wait Until Element Is Visible    ${LOGIN USERNAME INPUT}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Microsite sign-in form: Waited ${TIMEOUT MEDIUM}: ${ERROR INPUT NOT FOUND}
    Input Text    ${LOGIN USERNAME INPUT}    ${username}
    Input Text    ${LOGIN PASSWORD INPUT}    ${password}
    Click Button    ${LOGIN SUBMIT BUTTON}
    Wait Until Element Is Visible    ${MICROSITE SIGNED IN MARKER}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Microsite sign-in: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}

Open Microsite Login Page
    [Documentation]    Opens the contacts page with optional browser options from the environment.
    ${browser options}=    Get Environment Variable    BROWSER_OPTIONS    default=${EMPTY}
    IF    $browser options
        Open Browser    url=${MICROSITE URL}/contacts    browser=${BROWSER}    options=${browser options}
    ELSE
        Open Browser    url=${MICROSITE URL}/contacts    browser=${BROWSER}
    END
    Set Window Size    1440    900
