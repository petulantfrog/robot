*** Settings ***
Documentation    Numbered data and scenarios for microsite contact import validation tests.
...              Imports are checked for invalid batches and duplicate email addresses.

Library    Collections
Resource    ../../../../API/Microsite_Contacts.resource


*** Variables ***
# Used in test case Reject Invalid Contact Batch And Expect 422 Response
${01 PREFIX}=    03api04invalid
&{01 VALID CONTACT}=    email=${01 PREFIX}-valid@example.com
...                     first_name=${01 PREFIX} Valid
...                     opt_in_status=subscribed
&{01 INVALID CONTACT}=    email=not-an-email
...                       first_name=${01 PREFIX} Invalid
...                       opt_in_status=subscribed
@{01 TEST CONTACTS}=    ${01 VALID CONTACT}    ${01 INVALID CONTACT}

# Used in test case Reject Duplicate Contact And Expect 409 Response
${02 PREFIX}=    03api05duplicate
&{02 TEST CONTACT}=    email=${02 PREFIX}-same@example.com
...                     first_name=${02 PREFIX} Duplicate
...                     opt_in_status=subscribed


*** Keywords ***
Reject Invalid Microsite Contact Batch
    [Documentation]    Rejects an invalid batch and confirms its valid row was not partially imported.
    ...                Arguments:
    ...                - *contact data*: Batch containing valid and invalid contacts.
    ...                - *valid contact*: Contact that must not be stored when the batch is rejected.
    [Arguments]    ${contact data}    ${valid contact}
    ${response}=    Microsite POST Import Contacts    contact data=${contact data}
    ...    expected http response=422
    Should Contain    ${response.text}    invalid
    ${contacts response}=    Microsite GET Contacts
    Should Not Contain    ${contacts response.json()}    ${valid contact}

Import Microsite Contact For Duplicate Test
    [Documentation]    Creates the existing contact required by a duplicate-import test.
    ...                Arguments:
    ...                - *contact data*: Contact to provision before the duplicate request.
    ...                - *prefix*: Prefix for clearing data left by an earlier attempt.
    [Arguments]    ${contact data}    ${prefix}
    Microsite DELETE Test Data    prefix=${prefix}
    ${contacts}=    Create List    ${contact data}
    Microsite POST Import Contacts    contact data=${contacts}    expected http response=200

Reject Duplicate Microsite Contact
    [Documentation]    Rejects an existing email address and confirms the stored contact remains unchanged.
    ...                Arguments:
    ...                - *contact data*: Duplicate contact request.
    [Arguments]    ${contact data}
    ${contacts}=    Create List    ${contact data}
    ${response}=    Microsite POST Import Contacts    contact data=${contacts}
    ...    expected http response=409
    Should Contain    ${response.text}    exists
    ${contacts response}=    Microsite GET Contacts
    ${stored count}=    Count Values In List    ${contacts response.json()}    ${contact data}
    Should Be Equal As Integers    ${stored count}    1
