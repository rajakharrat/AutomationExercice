*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Register User

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Enregistrement Utilisateur
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
  # EnregistrementUtilisateur.Vérification chargement page
    EnregistrementUtilisateur.Cliquer pour s'identifier
    EnregistrementUtilisateur.Vérification Texte de connexion
    EnregistrementUtilisateur.Saisir l'email et name     ${NAME}   ${EMAIL}
    EnregistrementUtilisateur.Cliquer sur le bouton de connexion
    wait until element is visible      ${Text_ASSERT_FORMULAIRE}
    sleep    2s
    EnregistrementUtilisateur.Remplissage du formulaire        ${NAME}     ${password}
    EnregistrementUtilisateur.Ajout des informations secondaires    ${First_Name}   ${Last_Name}  ${Company}   ${Adresse1}  ${Adresse2}      ${State}    ${CITY}     ${Code}      ${mobile_number}
    EnregistrementUtilisateur.Verification de la creation de l'utilisateur
    EnregistrementUtilisateur.Suppression d'un utilisateur

