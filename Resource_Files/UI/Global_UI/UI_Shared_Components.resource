*** Settings ***
Documentation    Shared selectors used by microsite authentication and navigation.


*** Variables ***
${LOGIN USERNAME INPUT}=    //input[@id="username"]
${LOGIN PASSWORD INPUT}=    //input[@id="password"]
${LOGIN SUBMIT BUTTON}=    //form[@id="login-form"]//button[@type="submit"]
${MICROSITE SIGNED IN MARKER}=    //button[@id="app-sign-out"]
