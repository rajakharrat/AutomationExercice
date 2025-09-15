*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Ajouter produit recommendé
    wait until element is visible    ${INPUT_ASSERT_REC}
    scroll element into view    ${INPUT_ASSERT_REC}
    sleep    2s
    Click Element    ${INPUT_TEXT_ADD1}
    log    produit selectionne
    sleep    2s
    wait until element is visible    ${INPUT_TEXT_VIEW_CART}
    click element    ${INPUT_TEXT_VIEW_CART}
    location should be    https://automationexercise.com/view_cart
    ${desc1}=    Get Text    xpath=//tr[@id='product-1']//td[@class='cart_description']/p
    Should Be Equal    ${desc1}    Women > Tops
    log    Le produit existe dans le panier
