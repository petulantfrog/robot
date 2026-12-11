*** Settings ***
Documentation    Shared failure messages for microsite test waits and value assertions.

Resource    Test_Parameters.resource


*** Variables ***
${ERROR PAGE ELEMENT}=    Page element was not visible; ${ENVIRONMENT DETAIL}
${ERROR INPUT NOT FOUND}=    Input was not visible; ${ENVIRONMENT DETAIL}
${ERROR MODAL STILL OPEN}=    Contact dialog remained open; ${ENVIRONMENT DETAIL}
${ERROR VALUE MISMATCH}=    Response value did not match; ${ENVIRONMENT DETAIL}
