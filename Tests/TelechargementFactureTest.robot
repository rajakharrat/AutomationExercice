*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Verification adresse chekout

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/TelechargementFacture.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Verification Adresse chekcout
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    TelechargementFacture.Paiment du panier    ${NUM_CARD}     ${NUMB_CARD}        ${CVC_CARD}     ${Month_CARD}       ${YY_CARD}
    TelechargementFacture.Telechargement de la facture du panier
    TelechargementFacture.Suppression d'un utilisateur
