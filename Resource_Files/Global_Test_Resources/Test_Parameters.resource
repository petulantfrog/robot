*** Settings ***
Documentation    Shared microsite URL, browser, timeout, and run-detail variables.


*** Variables ***
${MICROSITE URL}=    %{MICROSITE_URL=http://localhost:8000}
${BROWSER}=    chrome
${TIMEOUT SHORT}=    5s
${TIMEOUT MEDIUM}=    10s
${TIMEOUT LONG}=    30s
${API REQUEST TIMEOUT}=    15
${ENVIRONMENT DETAIL}=    URL: ${MICROSITE URL}; browser: ${BROWSER}
