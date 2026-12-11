*** Settings ***
Documentation    Verifies that the microsite dashboard and its asynchronously loaded KPI cards are visible.
...              Tests sign in once for the suite and create no test data.

Resource    ../../../Resource_Files/Global_Test_Resources/Browser.resource
Resource    ../../../Resource_Files/Login/Login.resource
Resource    ../../../Resource_Files/UI/Global_UI/UI_Navigation.resource
Resource    ../../../Resource_Files/UI/Home/Home_Components.resource

Suite Setup    Login To Microsite
Suite Teardown    Ensure All Browsers Closed
Test Tags    UI    Home    Smoke
Test Template    Load Page And Validate Element


*** Variables ***
${HOME URL}=    ${MICROSITE URL}/


*** Test Cases ***
Dashboard Header Should Be Visible On Home Page
...    url=${HOME URL}
...    page element=${HOME HEADER}
    [Documentation]    Confirms the dashboard has loaded with its page heading.

Reporting Period Should Be Visible On Home Page
...    url=${HOME URL}
...    page element=${REPORTING PERIOD}
    [Documentation]    Confirms the dashboard provides its reporting-period selector.

Total Sales Should Be Visible On Home Page
...    url=${HOME URL}
...    page element=${TOTAL SALES}
    [Documentation]    Confirms the dashboard loads the total-sales KPI.

Order Count Should Be Visible On Home Page
...    url=${HOME URL}
...    page element=${ORDER COUNT}
    [Documentation]    Confirms the dashboard loads the order-count KPI.

Unique Customers Should Be Visible On Home Page
...    url=${HOME URL}
...    page element=${UNIQUE CUSTOMERS}
    [Documentation]    Confirms the dashboard loads the unique-customer KPI.

Average Order Value Should Be Visible On Home Page
...    url=${HOME URL}
...    page element=${AVERAGE ORDER VALUE}
    [Documentation]    Confirms the dashboard loads the average-order-value KPI.
