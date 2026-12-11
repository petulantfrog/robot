*** Settings ***
Documentation    Selectors for the microsite contacts grid and add-contact dialog.


*** Variables ***
${CONTACTS HEADER}=    xpath://main//h1[text()="Contacts"]
${CONTACTS TABLE}=    xpath://*[@id="contact-rows"]
${CONTACTS SEARCH INPUT}=    xpath://*[@id="contact-search"]
${CONTACTS STATUS FILTER}=    xpath://*[@id="status-filter"]
${NEW CONTACT BUTTON}=    xpath://*[@id="open-add-contact"]
${ADD CONTACT MODAL}=    xpath://*[@id="add-contact-dialog"]
${CONTACT FIRST NAME INPUT}=    xpath://*[@id="first-name"]
${CONTACT EMAIL INPUT}=    xpath://*[@id="contact-email"]
${CONTACT OPT-IN STATUS}=    xpath://*[@id="opt-in-status"]
${ADD CONTACT MODAL BUTTON}=    ${ADD CONTACT MODAL}//button[contains(@class,"add-contact-button")]
${CONTACT FORM STATUS}=    xpath://*[@id="contact-form-status"]
${CONTACT PAGE STATUS}=    xpath://*[@id="contact-page-status"]
${CONTACT DELETE BUTTON SUFFIX}=    button[contains(@class,"contact-delete-button")]
