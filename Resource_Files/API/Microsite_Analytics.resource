*** Settings ***
Documentation    API keywords for microsite orders and analytics KPIs.
...              Requires API_Setup.resource to be imported by the suite before these keywords are called.

Library    RequestsLibrary
Library    Collections
Resource    ../Global_Test_Resources/Test_Parameters.resource
Resource    Response_Validation.resource


*** Variables ***
&{API HEADERS}=    &{EMPTY}


*** Keywords ***
Microsite POST Create Order
    [Documentation]    Posts an order to the microsite API and validates the response.
    ...                Arguments:
    ...                - *order data*: Dictionary containing SKU, amount, purchase date, and customer email.
    ...                - *expected http response*: Expected status code.
    ...                Returns:
    ...                - The API response object.
    [Arguments]    ${order data}    ${expected http response}=200
    VAR    ${endpoint}    ${MICROSITE URL}/api/orders
    VAR    ${payload}    ${order data} on ${endpoint}
    Log    Sending POST request for order: ${payload}
    ${response}=    POST    ${endpoint}
    ...    json=${order data}
    ...    headers=${API HEADERS}
    ...    expected_status=any
    Validate API Response    payload=${payload}
    ...    response=${response}
    ...    expected http response=${expected http response}
    RETURN    ${response}

Microsite GET KPIs
    [Documentation]    Retrieves KPI values for the requested period and SKU prefix.
    ...                Arguments:
    ...                - *days*: Positive day count or all.
    ...                - *sku prefix*: Prefix used to isolate test orders.
    ...                - *expected http response*: Expected status code.
    ...                Returns:
    ...                - The API response object.
    [Arguments]    ${days}    ${sku prefix}    ${expected http response}=200
    VAR    ${endpoint}    ${MICROSITE URL}/api/analytics/kpis
    ${params}=    Create Dictionary    days=${days}    sku_prefix=${sku prefix}
    VAR    ${payload}    ${params} on ${endpoint}
    Log    Sending GET request for KPI data: ${payload}
    ${response}=    GET    ${endpoint}
    ...    params=${params}
    ...    headers=${API HEADERS}
    ...    expected_status=any
    Validate API Response    payload=${payload}
    ...    response=${response}
    ...    expected http response=${expected http response}
    RETURN    ${response}
