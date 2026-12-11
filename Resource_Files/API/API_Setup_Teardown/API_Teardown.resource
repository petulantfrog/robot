*** Settings ***
Documentation    Microsite API suite teardown keywords.

Library    RequestsLibrary
Resource    ../../Global_Test_Resources/Browser.resource


*** Keywords ***
Close Microsite API Session
    [Documentation]    Closes the API session opened by Generate API Headers.
    Delete All Sessions

Close Microsite API Session And All Browsers
    [Documentation]    Closes the API session and every browser after a UI suite.
    Ensure All Browsers Closed
    Delete All Sessions
