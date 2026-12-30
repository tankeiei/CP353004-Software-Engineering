*** Settings ***
Documentation     UAT-Lab5-002: ลงทะเบียนเข้าร่วมกิจกรรมไม่สำเร็จ
Resource          resource.robot
Test Setup        Open Event Registration Page
Test Teardown     Close Browser

*** Test Cases ***
Empty First Name
    [Documentation]    ไม่กรอก First Name
    Input Last Name       Sodsai
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Input Phone Number    081-001-1234
    Click Register Button
    Registration Should Fail With Message    Please enter your first name!!

Empty Last Name
    [Documentation]    ไม่กรอก Last Name
    Input First Name      Somsri
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Input Phone Number    081-001-1234
    Click Register Button
    Registration Should Fail With Message    Please enter your last name!!

Empty First Name And Last Name
    [Documentation]    ไม่กรอกทั้ง First Name และ Last Name
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Input Phone Number    081-001-1234
    Click Register Button
    Registration Should Fail With Message    Please enter your name!!

Empty Email
    [Documentation]    ไม่กรอก Email
    Input First Name      Somsri
    Input Last Name       Sodsai
    Input Organization    CS KKU
    Input Phone Number    081-001-1234
    Click Register Button
    Registration Should Fail With Message    Please enter your email!!

Empty Phone Number
    [Documentation]    ไม่กรอก Phone Number
    Input First Name      Somsri
    Input Last Name       Sodsai
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Click Register Button
    Registration Should Fail With Message    Please enter your phone number!!

Invalid Phone Number
    [Documentation]    กรอก Phone Number ผิดรูปแบบ (1234)
    Input First Name      Somsri
    Input Last Name       Sodsai
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Input Phone Number    1234
    Click Register Button
    Registration Should Fail With Message    Please enter a valid phone number, e.g., 081-234-5678, 081 234 5678, or 081.234.5678)
