*** Settings ***
Documentation    To validate the login form
Library    SeleniumLibrary
#Library    focus_click.py
Test Teardown    Close Browser
# Resource

*** Variables ***
${browser}              Chrome  
${URL}                  https://demoqa.com/text-box 
${Usernamefld}          id:userName 
${emailfd}              id:userEmail 
${CurrentAddress}       id:currentAddress
${PermanentAdd}         id:permanentAddress
${tbnSubmit}            id:submit
${VALIDUSERNAME}        Athena Fernando
${EMAIL}                athena@test.com
${CURRADDVAL}           current address
${PERADDVAL}            permanent address 
${contentBox}           //*[@id="output"]
${validateName}        id:name
${validateEmail}        id:email

*** Test Cases ***
Validate Successful Login
    Open the browser demoqa url
    Fill the login form
    Click on Button
    Wait untill content box is visible
    Validate the submitted values



*** Keywords ***
Open the browser demoqa url
    Create Webdriver    ${browser} 
    Go To               ${URL}

Fill the login form
    Input Text    ${Usernamefld}    ${VALIDUSERNAME} 
    Input Text    ${emailfd}    ${EMAIL}     
    Input Text    ${CurrentAddress}    ${CURRADDVAL}   
    Input Text    ${PermanentAdd}    ${PERADDVAL}   

Click on Button  
    Wait Until Element Is Visible    ${tbnSubmit}     timeout=10    
    Wait Until Element Is Enabled    ${tbnSubmit}    timeout=10 
    Set Focus To Element    ${tbnSubmit}
    Click Button    ${tbnSubmit}   

Wait untill content box is visible
    Wait Until Element Is Visible    ${contentBox} 

Validate the submitted values
    Wait Until Element Is Visible    ${contentBox}     timeout=10 
    Set Focus To Element    ${contentBox}
    Element Should Contain    ${validateName}    Athena
    Element Text Should Be    ${validateName}    Name:${VALIDUSERNAME}  
    Element Text Should Be    ${validateEmail}   Email:${EMAIL}  

