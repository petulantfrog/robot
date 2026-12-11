*** Settings ***
Documentation    Numbered test data and scenarios for microsite contact imports.
...              Contact batches are created with the POST import API and removed by test teardown.

Library    Collections
Resource    ../../../../API/Microsite_Contacts.resource


*** Variables ***
# Used in test case Import Subscribed Contact And Expect 200 Response
${01 PREFIX}=    03api01subscribed
&{01 TEST CONTACT}=    email=${01 PREFIX}-ada@example.com
...                     first_name=${01 PREFIX} Ada
...                     opt_in_status=subscribed

# Used in test case Import Pending Contact And Expect 200 Response
${02 PREFIX}=    03api02pending
&{02 TEST CONTACT}=    email=${02 PREFIX}-lin@example.com
...                     first_name=${02 PREFIX} Lin
...                     opt_in_status=pending

# Used in test case Import Unsubscribed Contact And Expect 200 Response
${03 PREFIX}=    03api03unsubscribed
&{03 TEST CONTACT}=    email=${03 PREFIX}-sam@example.com
...                     first_name=${03 PREFIX} Sam
...                     opt_in_status=unsubscribed

*** Keywords ***
Import Microsite Contact And Verify It Is Stored
    [Documentation]    Imports one contact and confirms it appears in the contacts API response.
    ...                Arguments:
    ...                - *contact data*: Microsite contact dictionary to import.
    [Arguments]    ${contact data}
    ${contacts}=    Create List    ${contact data}
    ${response}=    Microsite POST Import Contacts    contact data=${contacts}
    ...    expected http response=200
    VAR    ${result}    ${response.json()}
    Should Be Equal As Integers    ${result}[imported]    1
    Should Be Equal As Integers    ${result}[rejected]    0
    ${contacts response}=    Microsite GET Contacts
    Should Contain    ${contacts response.json()}    ${contact data}
