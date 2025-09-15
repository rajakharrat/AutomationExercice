*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Verification page connexion
    WAIT UNTIL ELEMENT IS VISIBLE    ${INPUT_CONTACT}
    click element    ${INPUT_CONTACT}
    wait until element is visible    ${INPUT_ASSERT_CONTACT}

Saise des renseignements
    [Arguments]     ${Name_Contact}     ${Email_Contact}    ${SUBJECT_Contact}
    input text    ${INPUT_NAME_CONTACT}     ${Name_Contact}
    input text    ${INPUT_EMAIL_CONTACT}     ${Email_Contact}
    input text    ${INPUT_SUBJECT_CONTACT}     ${SUBJECT_Contact}
    #upload fichier
    Wait Until Element Is Visible   ${INPUT_UPLOAD}
    Choose File    ${INPUT_UPLOAD}    ${FILE_PATH_CONTACT}
    Log     Fichier ${FILE_PATH_CONTACT} uploadé avec succès
    # Click Button
    click button    ${INPUT_SUBMIT_CONTACT}
    Sleep    2s
    Handle Alert    accept


Validation d'envoi message
    wait until element is visible    ${INPUT_TEXT_ASSERT_CONTACT}
    click element    ${INPUT_HOME_CONTACT}



