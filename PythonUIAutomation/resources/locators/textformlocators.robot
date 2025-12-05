*** Settings ***
Documentation     test form Page locators
Library           SeleniumLibrary


*** Variables ***
${Usernamefld}          id:userName 
${emailfd}              id:userEmail 
${CurrentAddress}       id:currentAddress
${PermanentAdd}         id:permanentAddress
${tbnSubmit}            id:submit
${contentBox}           //*[@id="output"]
${validateName}        id:name
${validateEmail}        id:email