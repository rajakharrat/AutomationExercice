*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Register while checkout

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AffichageProduit.robot
Resource    ../Ressources/EnregistrementWhileCheckout.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Register Whole Checkout
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    AffichageProduit.Vérifier Liste Produits Visible
    EnregistrementWhileCheckout.Enrgeistrer jusqu'à sortie  ${NUM_CARD}     ${NUMB_CARD}        ${CVC_CARD}     ${Month_CARD}       ${YY_CARD}