*** Settings ***
Library    SeleniumLibrary
Resource    ../Variables/Variables.robot
Variables    ../PO/Selecteur.py

*** Keywords ***
Verification Souscription Cart
    [Arguments]    ${Email_Contact}
    wait until element is visible   ${INPUT_TEXT_CART}
    click element    ${INPUT_TEXT_CART}
    location should be    https://automationexercise.com/view_cart
    scroll element into view    ${INPUT_AVERIFIER}
    wait until element is visible    ${INPUT_EMAIL_SOUSCRIPTION}
    input text  ${INPUT_EMAIL_SOUSCRIPTION}  ${Email_Contact}
    click button    ${INPUT_SUBMIT_SOUSCRIPTION}
    sleep    2s
  #  wait until element is visible    ${INPUT_ASSERT_SUCCES_SOUSCRIPTION}