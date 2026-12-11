*** Settings ***
Documentation    Dashboard page actions for microsite UI tests.
...              Selectors are defined in Home_Components.resource.

Library    Collections
Library    SeleniumLibrary
Resource    Home_Components.resource
Resource    ../Global_UI/UI_Navigation.resource
Resource    ../../Global_Test_Resources/Test_Parameters.resource
Resource    ../../Global_Test_Resources/Test_Errors.resource


*** Keywords ***
Dashboard KPI Values Should Match Test Data
    [Documentation]    Loads the dashboard and validates its displayed KPI values.
    ...                Arguments:
    ...                - *sku prefix*: Prefix isolating the test orders.
    ...                - *expected kpis*: Dictionary of expected values keyed by data-testid.
    [Arguments]    ${sku prefix}    ${expected kpis}
    Load Page And Validate Element
    ...    url=${MICROSITE URL}/?sku_prefix=${sku prefix}
    ...    page element=${HOME HEADER}
    Select From List By Value    ${REPORTING PERIOD}    all
    @{metrics}=    Get Dictionary Keys    ${expected kpis}
    FOR    ${metric}    IN    @{metrics}
        ${locator}=    Get From Dictionary    ${DASHBOARD KPI SELECTORS}    ${metric}
        ${expected value}=    Get From Dictionary    ${expected kpis}    ${metric}
        Wait Until Element Contains    ${locator}    ${expected value}
        ...    timeout=${TIMEOUT MEDIUM}
        ...    error=${metric}: Waited ${TIMEOUT MEDIUM}: ${ERROR VALUE MISMATCH}
        Element Text Should Be    ${locator}    ${expected value}
    END
