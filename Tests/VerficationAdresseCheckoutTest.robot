*** Settings ***
Library    SeleniumLibrary
Documentation       Test case : Verification adresse chekout

Resource    ../Ressources/ConnexionNavigateur.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Resource    ../Ressources/AjoutProduitCart.robot
Resource    ../Ressources/VerificationAdresseCheckout.robot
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
   Execute JavaScript
    ...    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
    EnregistrementUtilisateur.Cliquer pour s'identifier
    enregistrementutilisateur.vérification texte de connexion
    enregistrementutilisateur.saisir l'email et name     ${NAME}   ${EMAIL}
    enregistrementutilisateur.cliquer sur le bouton de connexion
    enregistrementutilisateur.remplissage du formulaire      ${NAME}     ${password}
    enregistrementutilisateur.ajout des informations secondaires        ${First_Name}   ${Last_Name}  ${Company}   ${Adresse1}  ${Adresse2}  ${State}    ${CITY}     ${Code}      ${mobile_number}
    sleep    2s
    enregistrementutilisateur.verification de la creation de l'utilisateur
    VerificationAdresseCheckout.Ajout d'un produit au panier





   # EnregistrementBeforeCheckout.payer avant chechout    ${NUM_CARD}     ${NUMB_CARD}        ${CVC_CARD}     ${Month_CARD}       ${YY_CARD}