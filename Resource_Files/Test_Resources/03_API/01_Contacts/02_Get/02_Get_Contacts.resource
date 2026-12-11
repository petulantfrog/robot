*** Settings ***
Documentation    Numbered test data and scenarios for retrieving contacts from the microsite contacts API.
...              Each test creates its own contact and removes it during teardown.

Library    Collections
Resource    ../../../../API/Microsite_Contacts.resource


*** Variables ***
# Used in test case Get Subscribed Contact And Expect 200 Response
${01 PREFIX}=    03api06getsubscribed
&{01 TEST CONTACT}=    email=${01 PREFIX}-ada@example.com
...                     first_name=${01 PREFIX} Ada
...                     opt_in_status=subscribed

# Used in test case Get Pending Contact And Expect 200 Response
${02 PREFIX}=    03api07getpending
&{02 TEST CONTACT}=    email=${02 PREFIX}-lin@example.com
...                     first_name=${02 PREFIX} Lin
...                     opt_in_status=pending


*** Keywords ***
Create Contact And Verify Microsite GET Response
    [Documentation]    Imports one contact and verifies it is returned by the contacts GET endpoint.
    ...                Arguments:
    ...                - *contact data*: Contact dictionary to import and retrieve.
    [Arguments]    ${contact data}
    ${contacts}=    Create List    ${contact data}
    Microsite POST Import Contacts    contact data=${contacts}
    ...    expected http response=200
    ${response}=    Microsite GET Contacts    expected http response=200
    Should Contain    ${response.json()}    ${contact data}
