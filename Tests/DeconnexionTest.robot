*** Settings ***
Library    SeleniumLibrary
Documentation       Test case 4 : Deconnexion Utilisateur

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Resource    ../Ressources/Authentification.robot
Resource    ../Ressources/Deconnexion.robot

Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Deconexion Session
    [Tags]    SANITY
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    EnregistrementUtilisateur.Cliquer pour s'identifier
    Authentification.Verification Connexion
    Authentification.Saisie des informations valides    ${EMAIL_connexion}       ${Password}
    deconnexion.deconnexion session

