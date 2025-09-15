*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Resource    ../Ressources/EnregistrementUtilisateur.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Paiment du panier
    [Arguments]     ${NUM_CARD}     ${NUMB_CARD}        ${CVC_CARD}     ${Month_CARD}       ${YY_CARD}
    #Clique boutton Add card
    mouse over    ${INPUT_TEXT_ADD1}
    scroll element into view    ${INPUT_TEXT_ADD1}
    Execute JavaScript    document.querySelectorAll("iframe[id^='aswift_']").forEach(e => e.style.display='none')
    Execute JavaScript    document.querySelector("a[data-product-id='1']").click()
    scroll element into view    ${INPUT_TEXT_ADD1}
    wait until element is visible     ${INPUT_TEXT_ADD1}
    Execute JavaScript
    ...    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
    Run Keyword And Ignore Error     Click Element    ${INPUT_TEXT_ADD1}
    Run Keyword And Ignore Error     Execute JavaScript    document.querySelector("a[data-product-id='a[data-product-id='1']']").click()

    #Clique bouton view card
    wait until page contains element    ${INPUT_TEXT_VIEW_CART}
    Wait Until Element Is Visible    xpath=//div[@id='cartModal']//a[@href='/view_cart']    10s
    Scroll Element Into View         xpath=//div[@id='cartModal']//a[@href='/view_cart']
    Click Element                    xpath=//div[@id='cartModal']//a[@href='/view_cart']

    location should be    https://automationexercise.com/view_cart
    click element    ${INPUT_TEXT_CHECK}
    click element     ${INPUT_LIEN_LOGIN}
    location should be    https://automationexercise.com/login

    EnregistrementUtilisateur.Cliquer pour s'identifier
    enregistrementutilisateur.vérification texte de connexion
    enregistrementutilisateur.saisir l'email et name     ${NAME}   ${EMAIL}
    enregistrementutilisateur.cliquer sur le bouton de connexion
    enregistrementutilisateur.remplissage du formulaire      ${NAME}     ${password}
    enregistrementutilisateur.ajout des informations secondaires        ${First_Name}   ${Last_Name}  ${Company}   ${Adresse1}  ${Adresse2}  ${State}    ${CITY}     ${Code}      ${mobile_number}
    enregistrementutilisateur.verification de la creation de l'utilisateur

    click element    ${INPUT_CART}
    click element    ${INPUT_TEXT_CHECK}

    #Vérification de l'affichage des données
    element text should be  ${INPUT_ADRS_A_VERIF}   ${Company}
    log     L'adresse est correcte
    #Ajouter le controle prix

    input text    //textarea[@name='message']   ttytytytytytyty
    #Informations CB
    click element    ${INPUT_PAYMENT}
    input text    ${INPUT_NAME_CARD}    ${NUM_CARD}
    input text    ${INPUT_NUMBER_CARD}    ${NUMB_CARD}
    input text    ${INPUT_CVC_CARD}    ${CVC_CARD}
    input text    ${INPUT_EXMONTH_CARD}    ${Month_CARD}
    input text    ${INPUT_EXYY_CARD}    ${YY_CARD}
    click button        //button[@id='submit']
    sleep    2s


Telechargement de la facture du panier
    location should contain     https://automationexercise.com/payment_done/
      sleep    2s
    wait until element is visible    ${INPUT_FACTURE}
    click element    ${INPUT_FACTURE}
    wait until element is visible    ${ INPUT_CONT_FACT}
    click element    ${ INPUT_CONT_FACT}

Suppression d'un utilisateur
    click element    ${INPUT_DELETE_BUTTON}
    wait until element is visible    ${INPUT_ASSERT_TEXT_DELETE}
    page should contain element    ${INPUT_ASSERT_TEXT_DELETE}
    click Element    ${INPUT_BOUTON_CONTINUE}
    sleep    2s