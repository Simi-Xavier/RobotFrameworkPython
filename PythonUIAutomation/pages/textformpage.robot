*** Settings ***
Documentation     test form Page pecific Keywords
Library           SeleniumLibrary
Resource          ../resources/locators/textformlocators.robot


*** Variables ***
${VALIDUSERNAME}        Athena Fernando
${EMAIL}                athena@test.com
${CURRADDVAL}           current address
${PERADDVAL}            permanent address 

*** Keywords ***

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

