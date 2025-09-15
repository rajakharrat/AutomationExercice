*** Settings ***
Library    SeleniumLibrary

Resource    ../Variables/Variables.robot


*** Keywords ***
Ouverture Navigateur
    [Arguments]    ${URL}   ${BROWSER}
    open browser    ${URL}   ${BROWSER}
    maximize browser window


Fermeture Navigateur
     close all browsers
