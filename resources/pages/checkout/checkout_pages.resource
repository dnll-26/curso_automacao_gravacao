*** Settings ***
Resource    ../../imports/package.resource
Variables    ../../element/checkout/checkout_element.py

*** Keywords ***
Preencher Informações De Checkout
    ${nome}=    FakerLibrary.Name
    ${sobre_nome}=    FakerLibrary.Last Name
    ${postal_code}=    FakerLibrary.Postcode

    Input Text    ${CHECKOUT_INPUT_FIST_NAME}    ${nome}
    
    Input Text    ${CHECKOUT_INPUT_LAST_NAME}    ${sobre_nome}

    Input Text    ${CHECKOUT_INPUT_POSTAL_CODE}    ${postal_code}

    Click Button    ${CHHECKOUT_BTN_CONTINUE}