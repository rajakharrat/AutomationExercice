*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Souscription cart

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/SouscriptionCart.robot
Resource    ../Ressources/Subscruption.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Verification Souscription
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    SouscriptionCart.Verification Souscription Cart     ${Email_Contact}

