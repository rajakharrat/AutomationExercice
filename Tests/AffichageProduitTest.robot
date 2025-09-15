*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Affichege des list de produit et leurs details

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/AffichageProduit.robot
Variables    ../PO/Selecteur.py

Suite Setup    Ouverture Navigateur      ${URL}   ${BROWSER}
Suite Teardown    Fermeture Navigateur

*** Test Cases ***
Affichage liste des produits
    [Tags]    SANITY
    set screenshot directory    ${TEMPDIR}
 #Accepter les cookies
    Wait Until Element Is Visible    xpath=//button[contains(., "Autoriser")]
    Click Button    xpath=//button[contains(., "Autoriser")]
    affichageproduit.Vérifier Liste Produits Visible
    affichageproduit.pointer le premier element de la liste
