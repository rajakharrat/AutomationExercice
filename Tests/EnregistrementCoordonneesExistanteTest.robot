*** Settings ***
Library    SeleniumLibrary
Documentation       Test case 5 : Connexion avec des donnees existantes on n'a pas utilisé des ressources vu que on a ajouté juste un wait sur le controle de message d'erreur indicatif

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot


Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Enregistrement avec donnees existantes
    [Tags]    SANITY
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    EnregistrementUtilisateur.Cliquer pour s'identifier
    EnregistrementUtilisateur.Vérification Texte de connexion
    EnregistrementUtilisateur.Saisir l'email et name   ${NAME}   ${EMAIL_connexion}
    EnregistrementUtilisateur.Cliquer sur le bouton de connexion
    wait until element is visible     ${INPUT_EMAIL_EXISTANT}


