*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Contacter Support

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/ContactUs.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Contacter technique
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    contactus.verification page connexion
    contactus.saise des renseignements    ${Name_Contact}     ${Email_Contact}    ${SUBJECT_Contact}
    contactus.validation d'envoi message

