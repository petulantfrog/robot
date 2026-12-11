*** Settings ***
Documentation    Shared browser lifecycle keywords for microsite UI suites.

Library    SeleniumLibrary
Resource    ../Login/Login.resource


*** Keywords ***
Browser Session Is Responsive
    [Documentation]    Checks the current browser session and reopens the authenticated app if it has stopped.
    ${previous failure keyword}=    Register Keyword To Run On Failure    NONE
    ${status}    ${message}=    Run Keyword And Ignore Error    Get Title
    Register Keyword To Run On Failure    ${previous failure keyword}
    IF    $status == "FAIL"
        Log    Browser health check failed (${message}); restarting the browser session.    WARN
        Ensure All Browsers Closed
        Login To Microsite
    END

Ensure All Browsers Closed
    [Documentation]    Closes all browser sessions after a UI suite.
    ${previous failure keyword}=    Register Keyword To Run On Failure    NONE
    Run Keyword And Ignore Error    Close All Browsers
    Register Keyword To Run On Failure    ${previous failure keyword}
