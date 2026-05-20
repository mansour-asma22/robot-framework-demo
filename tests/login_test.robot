*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://the-internet.herokuapp.com/login

*** Test Cases ***
Valid Login Test
    Open Browser    ${URL}    chrome
    Input Text    id=username    tomsmith
    Input Text    id=password    SuperSecretPassword!
    Click Button    xpath=//button[@type="submit"]
    Wait Until Page Contains    Secure Area    5s
    Close Browser