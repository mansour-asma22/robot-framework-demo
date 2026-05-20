*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://www.google.com

*** Test Cases ***
Open Google And Verify Title
    Open Browser    ${URL}    chrome
    Title Should Be    Google
    Close Browser