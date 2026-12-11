*** Settings ***
Documentation    Actions for creating, searching, filtering, and deleting microsite contacts.
...              Selectors are defined in Audience_Contact_Components.resource.

Library    Collections
Library    SeleniumLibrary
Resource    ../../Global_Test_Resources/Test_Parameters.resource
Resource    ../../Global_Test_Resources/Test_Errors.resource
Resource    ../Global_UI/UI_Navigation.resource
Resource    Audience_Contact_Components.resource


*** Keywords ***
Create Microsite Contact In Modal
    [Documentation]    Creates a contact through the add-contact dialog and validates the outcome.
    ...                Arguments:
    ...                - *contact data*: Dictionary containing first name, email, and opt-in status.
    ...                - *expected error*: Expected inline error, or ${None} for successful creation.
    [Arguments]    ${contact data}    ${expected error}
    Load Page And Validate Element    url=${MICROSITE URL}/contacts
    ...    page element=${CONTACTS HEADER}
    Click Button    ${NEW CONTACT BUTTON}
    Wait Until Element Is Visible    ${ADD CONTACT MODAL}
    ...    timeout=${TIMEOUT SHORT}
    ...    error=Add contact dialog: Waited ${TIMEOUT SHORT}: ${ERROR PAGE ELEMENT}
    ${first name}=    Get From Dictionary    ${contact data}    first_name
    ${email}=    Get From Dictionary    ${contact data}    email
    ${opt-in status}=    Get From Dictionary    ${contact data}    opt_in_status
    Input Text In Element    element=${CONTACT FIRST NAME INPUT}    text=${first name}
    Input Text In Element    element=${CONTACT EMAIL INPUT}    text=${email}
    Select From List By Value    ${CONTACT OPT-IN STATUS}    ${opt-in status}
    Click Button    ${ADD CONTACT MODAL BUTTON}
    IF    $expected_error is None
        Wait Until Element Is Not Visible    ${ADD CONTACT MODAL}
        ...    timeout=${TIMEOUT MEDIUM}
        ...    error=Contact dialog: Waited ${TIMEOUT MEDIUM}: ${ERROR MODAL STILL OPEN}
        Wait Until Element Contains    ${CONTACT PAGE STATUS}    ${first name} was added to contacts.
        ...    timeout=${TIMEOUT MEDIUM}
        ...    error=Contact creation: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}
    ELSE
        Wait Until Element Contains    ${CONTACT FORM STATUS}    ${expected error}
        ...    timeout=${TIMEOUT MEDIUM}
        ...    error=Contact form error: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}
    END

Search Microsite Contacts And Filter By Status
    [Documentation]    Searches contacts and verifies that the status filter shows only the requested status.
    ...                Arguments:
    ...                - *search term*: Text shared by the test contacts.
    ...                - *status*: Status to keep visible.
    ...                - *excluded email*: Email address expected to be filtered out.
    [Arguments]    ${search term}    ${status}    ${excluded email}
    Load Page And Validate Element    url=${MICROSITE URL}/contacts
    ...    page element=${CONTACTS HEADER}
    Input Text In Element    element=${CONTACTS SEARCH INPUT}    text=${search term}
    VAR    ${excluded row}    ${CONTACTS TABLE}//tr[@data-contact-email="${excluded email}"]
    Wait Until Element Is Visible    ${excluded row}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Contact search: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}
    Select From List By Value    ${CONTACTS STATUS FILTER}    ${status}
    Wait Until Element Is Not Visible    ${excluded row}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Contact status filter: Waited ${TIMEOUT MEDIUM}: excluded contact remained visible.
    VAR    ${visible rows}    ${CONTACTS TABLE}//tr[@data-opt-in-status="${status}" and not(@hidden)]
    Wait Until Element Is Visible    ${visible rows}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Contact status filter: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}
    ${visible count}=    Get Element Count    ${visible rows}
    Should Be Equal As Integers    ${visible count}    1

Delete Microsite Contact From Grid
    [Documentation]    Deletes the named contact from the contacts grid and verifies the success message.
    ...                Arguments:
    ...                - *email*: Contact email used to identify the row.
    ...                - *first name*: Contact name used in the deletion confirmation.
    [Arguments]    ${email}    ${first name}
    Load Page And Validate Element    url=${MICROSITE URL}/contacts
    ...    page element=${CONTACTS HEADER}
    VAR    ${contact row}    ${CONTACTS TABLE}//tr[@data-contact-email="${email}"]
    Wait Until Element Is Visible    ${contact row}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Contact row: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}
    VAR    ${contact delete button}    ${contact row}//${CONTACT DELETE BUTTON SUFFIX}
    Click Button    ${contact delete button}
    Handle Alert    action=ACCEPT    timeout=${TIMEOUT SHORT}
    Wait Until Element Contains    ${CONTACT PAGE STATUS}    ${first name} was deleted from contacts.
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Contact deletion: Waited ${TIMEOUT MEDIUM}: ${ERROR PAGE ELEMENT}
    Wait Until Element Is Not Visible    ${contact row}
    ...    timeout=${TIMEOUT MEDIUM}
    ...    error=Contact deletion: Waited ${TIMEOUT MEDIUM}: contact row remained visible.
