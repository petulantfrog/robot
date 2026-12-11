*** Settings ***
Documentation    Selectors for the microsite contacts grid and add-contact dialog.


*** Variables ***
${CONTACTS HEADER}=    //main//h1[text()="Contacts"]
${CONTACTS TABLE}=    //*[@id="contact-rows"]
${CONTACTS SEARCH INPUT}=    //*[@id="contact-search"]
${CONTACTS STATUS FILTER}=    //*[@id="status-filter"]
${NEW CONTACT BUTTON}=    //*[@id="open-add-contact"]
${ADD CONTACT MODAL}=    //*[@id="add-contact-dialog"]
${CONTACT FIRST NAME INPUT}=    //*[@id="first-name"]
${CONTACT EMAIL INPUT}=    //*[@id="contact-email"]
${CONTACT OPT IN STATUS}=    //*[@id="opt-in-status"]
${ADD CONTACT MODAL BUTTON}=    ${ADD CONTACT MODAL}//button[contains(@class,"add-contact-button")]
${CONTACT FORM STATUS}=    //*[@id="contact-form-status"]
${CONTACT PAGE STATUS}=    //*[@id="contact-page-status"]
${CONTACT DELETE BUTTON SUFFIX}=    button[contains(@class,"contact-delete-button")]
