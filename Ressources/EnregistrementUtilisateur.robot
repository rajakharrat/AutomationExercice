*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Vérification chargement page
     wait until element is visible  ${TEXT_ASSERT_PAGE}
     sleep    5s

Cliquer pour s'identifier
    click element    ${BUTTON_LOGIN}
    sleep    5s

Vérification Texte de connexion
    Wait Until Page Contains Element    ${TEXT_ASSERT_CONNEXION}
    Page Should Contain Element         ${TEXT_ASSERT_CONNEXION}
    sleep    2s

Saisir l'email et name
    [Arguments]     ${NAME}   ${EMAIL}
    input text    ${NAME_INPUT}   ${NAME}
    sleep    1s
    input text    ${EMAIL_INPUT}    ${EMAIL}

Cliquer sur le bouton de connexion
    click button    ${SIGNIN_BUTTON}
    sleep   1s

Remplissage du formulaire
    [Arguments]     ${NAME}     ${password}
    click element    ${INPUT_TITLE}
    radio button should be set to    title   Mrs
    sleep    1s
    input text    ${INPUT_NAME}     ${NAME}
    input text      ${INPUT_PASSWORD}       ${password}
    sleep    2s
    select from list by label    ${INPUT_DAY_QUARTER}   ${jour}
    select from list by label    ${INPUT_DAY_MONTH}     ${Month}
    select from list by label    ${INPUT_DAY_YEAR}      ${Year}
    sleep    1s
    select checkbox     ${INPUT_CHECK}
    sleep       1s
    select checkbox    ${INPUT_CHECK2}
    sleep   2s


Ajout des informations secondaires
    [Arguments]     ${First_Name}   ${Last_Name}  ${Company}   ${Adresse1}  ${Adresse2}  ${State}    ${CITY}     ${Code}      ${mobile_number}
    INPUT TEXT  ${INPUT_FIRST_NAME}     ${First_Name}
    INPUT TEXT    ${INPUT_LAST_NAME}       ${Last_Name}
    Input text  ${INPUT_COMPANY}        ${Company}
    INPUT TEXT    ${INPUT_ADRESSE1}     ${Adresse1}
    INPUT TEXT    ${INPUT_ADRESSE2}     ${Adresse2}
    select from list by label    ${INPUT_CONTRY}       United States
    input text    ${INPUT_STATE}    ${State}
    input text    ${INPUT_CITY}    ${CITY}
    input text    ${INPUT_CODE}    ${Code}
    input text    ${INPUT_NUMBER_PHONE}    ${mobile_number}
    click button    ${INPUT_BUTTON}


Verification de la creation de l'utilisateur
    Location Should Be    https://automationexercise.com/account_created
    Log    Je suis sur la page Account Created
    wait until element is visible    ${INPUT_ASSERT_TEXT}
    Page Should Contain Element     ${INPUT_ASSERT_TEXT}
    Log    Je suis sur la page Account Created
    click element    ${INPUT_BOUTON_CONTINUE}
    sleep   2s

Suppression d'un utilisateur
    Location Should Be    https://automationexercise.com/
    wait until element is visible    ${INPUT_VISIBILITY_COUNT}
    Log    Je suis sur la page d'acceuil
    click element    ${INPUT_DELETE_BUTTON}
    wait until element is visible    ${INPUT_ASSERT_TEXT_DELETE}
    page should contain element    ${INPUT_ASSERT_TEXT_DELETE}
    click Element    ${INPUT_BOUTON_CONTINUE}
    sleep    2s
