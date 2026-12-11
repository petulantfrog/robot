*** Settings ***
Documentation    Tests validation errors from the microsite contact import API.
...              Invalid batches must not partially import data, and duplicate emails must remain unchanged.

Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Setup.resource
Resource    ../../../../Resource_Files/API/API_Setup_Teardown/API_Teardown.resource
Resource    ../../../../Resource_Files/API/Microsite_Contacts.resource
Resource    ../../../../Resource_Files/Test_Resources/03_API/01_Contacts/01_Import/02_Import_Contact_Validation.resource

Suite Setup    Generate API Headers
Suite Teardown    Close Microsite API Session
Test Tags    API    Contacts    Regression


*** Test Cases ***
Reject Invalid Contact Batch And Expect 422 Response
    [Documentation]    Rejects the full batch when one contact is invalid and confirms the valid row was not added.
    [Setup]    Microsite DELETE Test Data    prefix=${01 PREFIX}
    Reject Invalid Microsite Contact Batch    contact data=${01 TEST CONTACTS}
    ...    valid contact=${01 VALID CONTACT}
    [Teardown]    Microsite DELETE Test Data    prefix=${01 PREFIX}

Reject Duplicate Contact And Expect 409 Response
    [Documentation]    Rejects an existing email and confirms the original contact is still stored once.
    [Setup]    Import Microsite Contact For Duplicate Test
    ...    contact data=${02 TEST CONTACT}
    ...    prefix=${02 PREFIX}
    Reject Duplicate Microsite Contact    contact data=${02 TEST CONTACT}
    [Teardown]    Microsite DELETE Test Data    prefix=${02 PREFIX}
