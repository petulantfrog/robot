*** Settings ***
Documentation    Shared browser lifecycle keywords for microsite UI suites.

Library    SeleniumLibrary


*** Keywords ***
Ensure All Browsers Closed
    [Documentation]    Closes all browser sessions after a UI suite.
    ${previous failure keyword}=    Register Keyword To Run On Failure    NONE
    Run Keyword And Ignore Error    Close All Browsers
    Register Keyword To Run On Failure    ${previous failure keyword}
