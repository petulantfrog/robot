*** Settings ***
Documentation    Tests that imported microsite contacts can be retrieved through the contacts API.
...              Each test provisions one contact and removes it by a unique prefix.

Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Setup.resource
Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Teardown.resource
Resource    ../../../../Resource_Files/API/Microsite_Contacts.resource
Resource    ../../../../Resource_Files/Test_Resources/03_API/01_Contacts/02_Get/02_Get_Contacts.resource

Suite Setup    Generate API Headers
Suite Teardown    Close Microsite API Session
Test Tags    API    Contacts    Smoke
Test Template    Verify Contact Is Returned By Microsite GET Response


*** Test Cases ***
Get Subscribed Contact And Expect 200 Response
...    contact data=${01 TEST CONTACT}
    [Documentation]    Retrieves the subscribed contact and confirms the GET response contains its details.
    [Setup]    Create Contact For Microsite GET Test
    ...    contact data=${01 TEST CONTACT}
    ...    prefix=${01 PREFIX}
    [Teardown]    Microsite DELETE Test Data    prefix=${01 PREFIX}

Get Pending Contact And Expect 200 Response
...    contact data=${02 TEST CONTACT}
    [Documentation]    Retrieves the pending contact and confirms the GET response contains its details.
    [Setup]    Create Contact For Microsite GET Test
    ...    contact data=${02 TEST CONTACT}
    ...    prefix=${02 PREFIX}
    [Teardown]    Microsite DELETE Test Data    prefix=${02 PREFIX}
