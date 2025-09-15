*** Settings ***
Library    SeleniumLibrary
Variables    ../PO/Selecteur.py


*** Keywords ***
Verification Connexion
    Location Should Be    https://automationexercise.com/login
    Log    Je suis sur la page d'authentification
    wait until element is visible       ${INPUT_ASSERT_TEXT_CONNEXION_REUSSITE}
    page should contain element    ${INPUT_ASSERT_TEXT_CONNEXION_REUSSITE}
    sleep       2s


Saisie des informations valides
    [Arguments]    ${EMAIL_connexion}       ${Password}
    Location Should Be    https://automationexercise.com/login
    Log    Je suis sur la page d'authentification
    input text   ${INPUT_EMAIL}     ${EMAIL_connexion}
    input text     ${INPUT_PASSWORD}        ${Password}
    click button    ${INPUT_LOGIN}



