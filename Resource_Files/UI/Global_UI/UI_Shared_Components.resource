*** Settings ***
Documentation    Shared selectors used by microsite authentication and navigation.


*** Variables ***
${LOGIN USERNAME INPUT}=    xpath://*[@id="username"]
${LOGIN PASSWORD INPUT}=    xpath://*[@id="password"]
${LOGIN SUBMIT BUTTON}=    xpath://*[@id="login-form"]//button[@type="submit"]
${MICROSITE SIGNED-IN MARKER}=    xpath://*[@id="app-sign-out"]
