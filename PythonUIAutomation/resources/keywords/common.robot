*** Settings ***
Documentation    A resource file with reusable keywords and variables.
...    The system specific keywords created here from our own
...    domain specific language. They utilize keywords provided
...    by the imported selenium library.
Library    SeleniumLibrary


*** Variables ***
${browser}              Chrome  
${URL}                  https://demoqa.com/text-box 


*** Keywords ***

Open the browser demoqa url
    Create Webdriver    ${browser} 
    Go To               ${URL}

Close Browser Session
    Close Browser

Verify that ${pagetitle} is displayed
    [Arguments]    ${expPageTitle}
    Element Should Be Visible    ${pagetitle}    ${expPageTitle}

Wait until ${eleVal} is displayed
     Wait Until Element Is Visible    ${eleVal}     timeout=10  

Setting focus on an ${Elementtofocus}    
    Set Focus To Element    ${Elementtofocus}