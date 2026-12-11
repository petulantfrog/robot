*** Settings ***
Documentation    Shared microsite page navigation and input keywords.

Library    SeleniumLibrary
Resource    ../../Global_Test_Resources/Browser.resource
Resource    ../../Global_Test_Resources/Test_Parameters.resource
Resource    ../../Global_Test_Resources/Test_Errors.resource


*** Keywords ***
Load Page And Validate Element
    [Documentation]    Loads a page and waits for its unique element to become visible.
    ...                Arguments:
    ...                - *url*: Full page URL.
    ...                - *page element*: Locator unique to the requested page.
    [Arguments]    ${url}    ${page element}
    Browser Session Is Responsive
    Go To    ${url}
    Wait Until Element Is Visible    ${page element}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=${page element} on ${url}: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}

Input Text In Element
    [Documentation]    Waits for a text field, then enters the supplied value.
    ...                Arguments:
    ...                - *element*: CSS or XPath locator for the input field.
    ...                - *text*: Text to enter.
    [Arguments]    ${element}    ${text}
    Wait Until Element Is Visible    ${element}
    ...    timeout=${TIMEOUT SHORT}
    ...    error=${element}: Waited ${TIMEOUT SHORT}: ${ERROR INPUT NOT FOUND}
    Click Element    ${element}
    Input Text    ${element}    ${text}
