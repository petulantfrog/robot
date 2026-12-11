*** Settings ***
Documentation    Tests successful imports of contacts with each supported consent status.
...              Contacts are created through the microsite import API and removed by unique prefix
...              after each test.

Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Setup.resource
Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Teardown.resource
Resource    ../../../../Resource_Files/API/Microsite_Contacts.resource
Resource    ../../../../Resource_Files/Test_Resources/03_API/01_Contacts/01_Import/01_Import_Contacts.resource

Suite Setup    Generate API Headers
Suite Teardown    Close Microsite API Session
Test Tags    API    Contacts    Smoke
Test Template    Import Microsite Contact And Verify It Is Stored


*** Test Cases ***
Import Subscribed Contact And Expect 200 Response
...    contact data=${01 TEST CONTACT}
    [Documentation]    Imports a subscribed contact and confirms it is returned by the contacts API.
    [Setup]    Microsite DELETE Test Data    prefix=${01 PREFIX}
    [Teardown]    Microsite DELETE Test Data    prefix=${01 PREFIX}

Import Pending Contact And Expect 200 Response
...    contact data=${02 TEST CONTACT}
    [Documentation]    Imports a pending contact and confirms it is returned by the contacts API.
    [Setup]    Microsite DELETE Test Data    prefix=${02 PREFIX}
    [Teardown]    Microsite DELETE Test Data    prefix=${02 PREFIX}

Import Unsubscribed Contact And Expect 200 Response
...    contact data=${03 TEST CONTACT}
    [Documentation]    Imports an unsubscribed contact and confirms it is returned by the contacts API.
    [Setup]    Microsite DELETE Test Data    prefix=${03 PREFIX}
    [Teardown]    Microsite DELETE Test Data    prefix=${03 PREFIX}
