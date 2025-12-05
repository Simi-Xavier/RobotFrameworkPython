*** Settings ***
Documentation     To validate the login form
Library           SeleniumLibrary
Resource          ../resources/keywords/common.robot
Resource          ../pages/textformpage.robot


Test Setup        Open the browser demoqa url
Test Teardown     Close Browser Session



*** Test Cases ***
Validate Successful Login
    [Tags]    ui
    Fill the login form
    Click on Button
    Wait untill content box is visible
    Validate the submitted values