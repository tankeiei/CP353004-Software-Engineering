*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${SERVER}              localhost:7272
${BROWSER}             Chrome
${DELAY}               0
${REGISTRATION URL}    http://${SERVER}/Lab5/Registration.html
${SUCCESS URL}         http://${SERVER}/Lab5/Success.html

*** Keywords ***
Open Event Registration Page
    Open Browser    ${REGISTRATION URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Event Registration Page Should Be Open

Event Registration Page Should Be Open
    Location Should Be    ${REGISTRATION URL}
    Title Should Be    Event Registration

Input First Name
    [Arguments]    ${firstname}
    Input Text    id=firstname    ${firstname}

Input Last Name
    [Arguments]    ${lastname}
    Input Text    id=lastname    ${lastname}

Input Organization
    [Arguments]    ${organization}
    Input Text    id=organization    ${organization}

Input Email
    [Arguments]    ${email}
    Input Text    id=email    ${email}

Input Phone Number
    [Arguments]    ${phone}
    Input Text    id=phone    ${phone}

Click Register Button
    Click Button    id=registerButton

Success Page Should Be Open
    Wait Until Location Contains    ${SUCCESS URL}    timeout=5s
    Title Should Be    Success
    Page Should Contain    Success
    Page Should Contain    Thank you for participating in our event

Registration Should Fail With Message
    [Arguments]    ${expected_message}
    Event Registration Page Should Be Open
    Page Should Contain    ${expected_message}
