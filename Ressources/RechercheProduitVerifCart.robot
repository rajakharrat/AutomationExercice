*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py
*** Variables ***
${BTN_ADD_CART}    xpath=//a[contains(@class,'add-to-cart')]
${BTN_CLOSE_MODAL}    xpath=//button[contains(@class,'close-modal')]
${MODAL_CART}    xpath=//div[@id='cartModal']

*** Keywords ***
Ajout produit recherché au panier
    ${count}=    Get Element Count    ${BTN_ADD_CART}
    ${count}=    Convert To Integer    ${count}
     ${buttons}=    Get WebElements    ${BTN_ADD_CART}
    Log To Console    Nombre de produits trouvés : ${count}

    FOR    ${btn}    IN     @{buttons}
       # ${index}=    Evaluate    ${i}+1
    SCROLL ELEMENT INTO VIEW      ${BTN_ADD_CART}
    LOG     le produit est visible
        # 1. Supprimer les pubs dynamiques avant chaque clic
     Execute JavaScript    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
   LOG     les ads sont supprimées
   Run Keyword And Ignore Error     Click Element    ${BTN_ADD_CART}
     LOG     le clique sur le bouton est bien passé
   Run Keyword And Ignore Error     Execute JavaScript    document.querySelector("a.add-to-cart").click()
   LOG     le clique sur le bouton est bien passé
        # 2. Récupérer l’élément du bouton
    ${element}=    Get WebElement    xpath=(//a[contains(@class,'add-to-cart')])
      LOG     le bouton est recupéré
        # 3. Cliquer via JS pour éviter l’interception
    wait until page contains element    ${INPUT_CONTINUE_SHOP}
    Wait Until Element Is Visible    ${INPUT_CONTINUE_SHOP}    10s
    Scroll Element Into View         ${INPUT_CONTINUE_SHOP}
    Click Element                   ${INPUT_CONTINUE_SHOP}
     Execute JavaScript    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
   LOG     les ads sont supprimées
   Run Keyword And Ignore Error     Click Element    ${BTN_ADD_CART}

      # 4. Gérer le popup du panier si présent
   Run Keyword And Ignore Error    Click Element    ${BTN_CLOSE_MODAL}
   Wait Until Element Is Not Visible    ${MODAL_CART}    timeout=5s
    END


Verification panier
    click element    ${INPUT_TEXT_CART}
    Wait Until Page Contains Element    xpath=//table[@id='cart']/tbody/tr
    ${items}=      Get WebElements    xpath=//table[@id='cart']/tbody/tr
    Should Not Be Empty    ${items}    Le panier est vide après ajout
    length should be   Greater Than ${items}    0    Le panier est vide






