*** Settings ***
Documentation    Numbered order data and scenario for dashboard KPI presentation tests.
...              Orders are isolated by SKU and customer email prefix for API cleanup.

Library    Collections
Library    DateTime
Resource    ../../../API/Microsite_Contacts.resource
Resource    ../../../API/Microsite_Analytics.resource
Resource    ../../../UI/Home/Home_Actions.resource


*** Variables ***
# Used in test case Dashboard Shows KPI Values For Test Orders
${01 PREFIX}=    04ui01kpi
&{01 ORDER ONE}=    sku=${01 PREFIX}-sku-1
...                 amount=20.00
...                 customer_email=${01 PREFIX}-customer-1@example.com
&{01 ORDER TWO}=    sku=${01 PREFIX}-sku-2
...                 amount=30.00
...                 customer_email=${01 PREFIX}-customer-2@example.com
@{01 TEST ORDERS}=    ${01 ORDER ONE}    ${01 ORDER TWO}
&{01 EXPECTED KPIS}=    total-sales=£50.00
...                     order-count=2
...                     unique-customers=2
...                     average-order-value=£25.00


*** Keywords ***
Create Dashboard Test Orders
    [Documentation]    Clears prior test data and creates orders with the current purchase date.
    ...                Arguments:
    ...                - *orders*: Test order dictionaries without purchase dates.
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
