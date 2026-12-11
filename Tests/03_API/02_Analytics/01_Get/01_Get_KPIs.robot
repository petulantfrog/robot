*** Settings ***
Documentation    Tests that the microsite KPI API calculates sales and customer metrics for isolated orders.
...              Orders are generated with the current purchase date and cleaned up after the test.

Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Setup.resource
Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Teardown.resource
Resource    ../../../../Resource_Files/API/Microsite_Contacts.resource
Resource    ../../../../Resource_Files/API/Microsite_Analytics.resource
Resource    ../../../../Resource_Files/Test_Resources/03_API/02_Analytics/01_Get/01_Get_KPIs.resource

Suite Setup    Generate API Headers
Suite Teardown    Close Microsite API Session
Test Tags    API    Home    Smoke


*** Test Cases ***
Get All-Time KPIs And Expect 200 Response
    [Documentation]    Validates all returned KPIs against the known totals for two isolated orders.
    [Setup]    Create Test Orders For KPI Retrieval
    ...    orders=${01 TEST ORDERS}
    ...    prefix=${01 PREFIX}
    Verify Microsite KPI Response
    ...    days=all
    ...    sku prefix=${01 PREFIX}
    ...    expected kpis=${01 EXPECTED KPIS}
    [Teardown]    Microsite DELETE Test Data    prefix=${01 PREFIX}
