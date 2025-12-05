*** Settings ***
Documentation     test form Page pecific Keywords
Library           SeleniumLibrary
Resource          ../resources/locators/checkboxlocators.robot
Resource          ../resources/keywords/common.robot



*** Keywords ***

Click on CheckBox link in home page
    Click Element    ${checkboxpagelink}  

Verify that checkbox page is displayed 
    Verify that ${checkpagetitle} is displayed    checkbox

Wait until the checkbox title is displayed
    Wait until ${checkpagetitle} is displayed

Set focus on checkbox field
    Setting focus on an ${checkboxhome}

Click on Home checkbox
    Click Element    ${checkboxhome}

Verify the confirmation message is display
    Verify that ${selectedtext} is displayed    You have selected :
    