*** Settings ***
Documentation    Verifies that the microsite contacts page exposes its main list and contact controls.
...              Tests sign in once for the suite and create no contact data.

Resource    ../../../Resource_Files/Global_Test_Resources/Browser.resource
Resource    ../../../Resource_Files/Login/Login.resource
Resource    ../../../Resource_Files/UI/Global_UI/UI_Navigation.resource
Resource    ../../../Resource_Files/UI/Audience/Audience_Contact_Components.resource

Suite Setup    Login To Microsite
Suite Teardown    Ensure All Browsers Closed
Test Tags    UI    Contacts    Smoke
Test Template    Load Page And Validate Element


*** Variables ***
${CONTACTS URL}=    ${MICROSITE URL}/contacts


*** Test Cases ***
Contacts Header Should Be Visible On Contacts Page
...    url=${CONTACTS URL}
...    page element=${CONTACTS HEADER}
    [Documentation]    Confirms the contacts page has loaded with its page heading.

Add Contact Button Should Be Visible On Contacts Page
...    url=${CONTACTS URL}
...    page element=${NEW CONTACT BUTTON}
    [Documentation]    Confirms the contacts page provides its add-contact action.

Search Input Should Be Visible On Contacts Page
...    url=${CONTACTS URL}
...    page element=${CONTACTS SEARCH INPUT}
    [Documentation]    Confirms the contacts page provides a search field.

Consent Status Filter Should Be Visible On Contacts Page
...    url=${CONTACTS URL}
...    page element=${CONTACTS STATUS FILTER}
    [Documentation]    Confirms the contacts page provides a consent-status filter.

Contacts Table Should Be Visible On Contacts Page
...    url=${CONTACTS URL}
...    page element=${CONTACTS TABLE}
    [Documentation]    Confirms the contacts page displays its contact list table.
