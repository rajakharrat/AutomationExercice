*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Deconnexion Session
    #Location Should Be    https://automationexercise.com/login
    wait until element is visible    ${INPUT_LOGOUT}
    sleep    2s
    click element    ${INPUT_LOGOUT}
    sleep    2s
    wait until element is visible    ${INPUT_ASSERT_TEXT_CONNEXION_REUSSITE}
    sleep   2s



