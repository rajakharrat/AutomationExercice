*** Settings ***
Library    SeleniumLibrary
Documentation       Test case 2+3 : Authentification reussie + echec

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AcceptCookiesAutomatique.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Resource    ../Ressources/AuthentificationReussite.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Connexion Avec des identifiants corretes
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    EnregistrementUtilisateur.Cliquer pour s'identifier
    AuthentificationReussite.Vérification Texte de connexion
    AuthentificationReussite.Saisie des informations    ${EMAIL_connexion}       ${Password}
    EnregistrementUtilisateur.Suppression d'un utilisateur


Connexion Invalids
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    EnregistrementUtilisateur.Cliquer pour s'identifier
    AuthentificationReussite.Vérification Texte de connexion
    AuthentificationReussite.Saisie des informations    ${EMAIL_connexion}       ${Password}
    wait until element is visible    ${INPUT_ASSERT_MESSAGE_ERREUR}
    page should contain element     ${INPUT_ASSERT_MESSAGE_ERREUR}
