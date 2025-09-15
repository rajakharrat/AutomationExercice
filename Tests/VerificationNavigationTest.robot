*** Settings ***
Library    SeleniumLibrary
Documentation       Test case 25/26: Srolling du bas en haut

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/VerificationNavigation.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Verification Boutton UP
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    VerificationNavigation.Verification boutton UP
    VerificationNavigation.Scroll sans Boutton
