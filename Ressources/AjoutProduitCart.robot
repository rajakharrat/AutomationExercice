*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Fermer Google Ads Si Présentes
    [Documentation]    Ferme ou masque les iframes Google Ads si elles apparaissent.
    ${ads}=    Get WebElements    css=iframe[id*='google_ads']
    FOR    ${ad}    IN    @{ads}
        Log    Masquage iframe Google Ads
        Execute JavaScript    arguments[0].style.display='none';    ${ad}
    END

Safe Click
    #[Arguments]    ${INPUT_TEXT_ADD1}
    [Documentation]    Clic sécurisé : scroll, hover si nécessaire, gestion des ads, fallback JS
    Scroll Element Into View    ${INPUT_TEXT_ADD1}
    Mouse Over                   ${INPUT_TEXT_ADD1}        # simule hover si overlay
    Fermer Google Ads Si Présentes
    Run Keyword And Ignore Error    Click Element    ${INPUT_TEXT_ADD1}
    Run Keyword And Ignore Error    Execute JavaScript    document.querySelector("//div[@class='btn btn-default add-to-cart']//a[@data-product-id='1']").click()

Ajouter Produit Au Panier
    #Selection first produit
    [Documentation]    Ajoute un produit au panier en toute sécurité
    location should be    https://automationexercise.com/products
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
    wait until page contains element    ${INPUT_CONTINUE_SHOP}
    Wait Until Element Is Visible    ${INPUT_CONTINUE_SHOP}    10s
    Scroll Element Into View         ${INPUT_CONTINUE_SHOP}
    Click Element                   ${INPUT_CONTINUE_SHOP}

    #SELECTIONNER 2 produits
    mouse over    ${INPUT_TEXT_ADD2}
    scroll element into view    ${INPUT_TEXT_ADD2}
    Execute JavaScript    document.querySelectorAll("iframe[id^='aswift_']").forEach(e => e.style.display='none')
    Execute JavaScript    document.querySelector("a[data-product-id='2']").click()
    scroll element into view    ${INPUT_TEXT_ADD2}
    wait until element is visible     ${INPUT_TEXT_ADD2}
    Execute JavaScript
    ...    document.querySelectorAll("iframe[id^='aswift_'], iframe[id^='google_ads']").forEach(e => e.remove())
    Run Keyword And Ignore Error     Click Element    ${INPUT_TEXT_ADD2}
    Run Keyword And Ignore Error     Execute JavaScript    document.querySelector("a[data-product-id='a[data-product-id='1']']").click()
Affichage produit dans le panier
   # click element    ${INPUT_TEXT_VIEW_CART}
    wait until page contains element    ${INPUT_TEXT_VIEW_CART}
    Wait Until Element Is Visible    xpath=//div[@id='cartModal']//a[@href='/view_cart']    10s
    Scroll Element Into View         xpath=//div[@id='cartModal']//a[@href='/view_cart']
    Click Element                    xpath=//div[@id='cartModal']//a[@href='/view_cart']

Verfication nombre de produit dans le panier
    #Verification nombre
    ${products}=    Get WebElements    xpath=//table[@id='cart_info_table']/tbody/tr
    Length Should Be    ${products}    2
    log    le nombre de produit est bien celui qu'est affiché
    # Verification Prix
    # Prix unitaires
    ${price1}=    Get Text    xpath=//tr[@id='product-1']//td[@class='cart_price']/p
    Should Be Equal    ${price1}    Rs. 500

    ${price2}=    Get Text    xpath=//tr[@id='product-2']//td[@class='cart_price']/p
    Should Be Equal    ${price2}    Rs. 400

    # Totaux
    ${total1}=    Get Text    xpath=//tr[@id='product-1']//td[@class='cart_total']/p
    Should Be Equal    ${total1}    Rs. 500

    ${total2}=    Get Text    xpath=//tr[@id='product-2']//td[@class='cart_total']/p
    Should Be Equal    ${total2}    Rs. 400


Vérification total produit Panier
    ${totals}=    Get WebElements    xpath=//table[@id='cart_info_table']/tbody/tr/td[@class='cart_total']/p
    ${calculated_total}=    Set Variable    0
    FOR    ${t}    IN    @{totals}
        ${price}=    Get Text    ${t}
        ${price_clean}=    Evaluate    int("${price}".replace("Rs.","").replace(" ","").strip())
        ${calculated_total}=    Evaluate    ${calculated_total} + ${price_clean}
    END
    ${displayed_total}=    Get Text    xpath=//tr[.//b[normalize-space()='Total Amount']]//p[@class='cart_total_price']
    ${displayed_clean}=    Evaluate    int("${displayed_total}".replace("Rs.","").replace(" ","").strip())
    Should Be Equal As Integers    ${calculated_total}    ${displayed_clean}
    log    le total est correct
