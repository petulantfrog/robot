*** Settings ***
Documentation    Verifies that dashboard KPI values reflect orders created for the test.
...              Test orders are created through the API and removed by prefix after the test.

Resource    ../../../Resource_Files/Global_Test_Resources/Browser.resource
Resource    ../../../Resource_Files/Login/Login.resource
Resource    ../../../Resource_Files/API/API_Setup_Teardown/API_Setup.resource
Resource    ../../../Resource_Files/API/API_Setup_Teardown/API_Teardown.resource
Resource    ../../../Resource_Files/API/Microsite_Contacts.resource
Resource    ../../../Resource_Files/Test_Resources/04_UI/02_Dashboard/01_KPI_Values.resource

Suite Setup    Login To Microsite And Generate API Headers
Suite Teardown    Close Microsite API Session And All Browsers
Test Tags    UI    Home    Smoke


*** Test Cases ***
Dashboard Shows KPI Values For Test Orders
    [Documentation]    Confirms the dashboard displays the expected totals for two isolated orders.
    [Setup]    Create Dashboard Test Orders
    ...    orders=${01 TEST ORDERS}
    ...    prefix=${01 PREFIX}
    Dashboard KPI Values Should Match Test Data    sku prefix=${01 PREFIX}
    ...    expected kpis=${01 EXPECTED KPIS}
    [Teardown]    Microsite DELETE Test Data    prefix=${01 PREFIX}
