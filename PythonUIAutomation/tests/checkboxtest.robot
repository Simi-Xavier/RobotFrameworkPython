*** Settings ***
Documentation     To validate the check Box
Library           SeleniumLibrary
Resource          ../resources/keywords/common.robot
Resource          ../pages/checkboxpage.robot


Test Setup        Open the browser demoqa url
Test Teardown     Close Browser Session


*** Test Cases ***

Check the Home CheckBox
    [Tags]    smoke     ui
    Click on CheckBox link in home page
    Verify that checkbox page is displayed
    Wait until the checkbox title is displayed
    Set focus on checkbox field
    Click on Home checkbox
    Verify the confirmation message is display
