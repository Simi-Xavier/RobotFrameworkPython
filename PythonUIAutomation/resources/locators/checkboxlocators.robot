*** Settings ***
Documentation     test form Page locators
Library           SeleniumLibrary

*** Variables ***

${checkboxpagelink}         //*[@id="item-1"]/span
#${eleVal}                  //*[@id="app"]/div/div/div/div[2]/h1
#${checkboxhome}            //*[@id="tree-node"]/ol/li/span/label/span[1]/svg
${checkboxhome}             //*[@id="tree-node"]/ol/li/span/label/span[1]
${checkpagetitle}          //*[@id="app"]/div/div/div/div[2]/h1
${selectedtext}            //*[@id="result"]/span[1]
