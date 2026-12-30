*** Settings ***
Documentation     UAT-Lab5-001: ลงทะเบียนเข้าร่วมกิจกรรมสำเร็จ
Resource          resource.robot
Test Setup        Open Event Registration Page
Test Teardown     Close Browser

*** Test Cases ***
Register Success
    [Documentation]    ลงทะเบียนสำเร็จโดยกรอกข้อมูลครบทุกช่อง
    Input First Name      Somsri
    Input Last Name       Sodsai
    Input Organization    CS KKU
    Input Email           somsri@kkumail.com
    Input Phone Number    081-001-1234
    Click Register Button
    Success Page Should Be Open

Register Success No Organization Info
    [Documentation]    ลงทะเบียนสำเร็จโดยไม่กรอกข้อมูล Organization (Optional)
    Input First Name      Somsri
    Input Last Name       Sodsai
    Input Email           somsri@kkumail.com
    Input Phone Number    081-001-1234
    Click Register Button
    Success Page Should Be Open
