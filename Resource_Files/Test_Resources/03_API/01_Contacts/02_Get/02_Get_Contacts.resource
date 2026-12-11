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
Create Contact For Microsite GET Test
    [Documentation]    Cleans and imports one contact as setup for a contacts GET test.
    ...                Arguments:
    ...                - *contact data*: Contact dictionary to import.
    ...                - *prefix*: Prefix for clearing data left by an earlier attempt.
    [Arguments]    ${contact data}    ${prefix}
    Microsite DELETE Test Data    prefix=${prefix}
    ${contacts}=    Create List    ${contact data}
    Microsite POST Import Contacts    contact data=${contacts}
    ...    expected http response=200

Verify Contact Is Returned By Microsite GET Response
    [Documentation]    Retrieves contacts and verifies the response contains the requested contact.
    ...                Arguments:
    ...                - *contact data*: Contact dictionary expected in the GET response.
    [Arguments]    ${contact data}
    ${response}=    Microsite GET Contacts    expected http response=200
    Should Contain    ${response.json()}    ${contact data}
