*** Settings ***
Documentation    Numbered test data and scenarios for microsite sales KPI API tests.
...              Orders are isolated by SKU and customer email prefix for test cleanup.

Library    Collections
Library    DateTime
Resource    ../../../../API/Microsite_Contacts.resource
Resource    ../../../../API/Microsite_Analytics.resource


*** Variables ***
# Used in test case Get All-Time KPIs And Expect 200 Response
${01 PREFIX}=    03api08kpi
&{01 ORDER ONE}=    sku=${01 PREFIX}-sku-1
...                 amount=20.00
...                 customer_email=${01 PREFIX}-customer-1@example.com
&{01 ORDER TWO}=    sku=${01 PREFIX}-sku-2
...                 amount=30.00
...                 customer_email=${01 PREFIX}-customer-2@example.com
@{01 TEST ORDERS}=    ${01 ORDER ONE}    ${01 ORDER TWO}
&{01 EXPECTED KPIS}=    total_sales=50.00
...                     order_count=2
...                     unique_customers=2
...                     average_order_value=25.00


*** Keywords ***
Create Test Orders For KPI Retrieval
    [Documentation]    Clears prior test data and creates orders with the current purchase date.
    ...                Arguments:
    ...                - *orders*: List of order dictionaries without purchase dates.
    ...                - *prefix*: Prefix for clearing data left by an earlier attempt.
    [Arguments]    ${orders}    ${prefix}
    Microsite DELETE Test Data    prefix=${prefix}
    ${purchase date}=    Get Current Date    result_format=%Y-%m-%d
    FOR    ${order}    IN    @{orders}
        ${order data}=    Copy Dictionary    ${order}
        Set To Dictionary    ${order data}    purchase_date=${purchase date}
        Microsite POST Create Order    order data=${order data}
        ...    expected http response=200
    END

Verify Microsite KPI Response
    [Documentation]    Retrieves KPI values and validates them against the expected values.
    ...                Arguments:
    ...                - *days*: KPI reporting period, or all.
    ...                - *sku prefix*: Prefix isolating the test orders.
    ...                - *expected kpis*: Expected KPI values.
    [Arguments]    ${days}    ${sku prefix}    ${expected kpis}
    ${response}=    Microsite GET KPIs    days=${days}    sku prefix=${sku prefix}
    ...    expected http response=200
    VAR    ${actual KPIs}    ${response.json()}
    @{metrics}=    Get Dictionary Keys    ${expected kpis}
    FOR    ${metric}    IN    @{metrics}
        Should Be Equal As Numbers    ${actual KPIs}[${metric}]    ${expected kpis}[${metric}]
    END
