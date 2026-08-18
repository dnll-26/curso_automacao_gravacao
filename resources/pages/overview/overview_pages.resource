*** Settings ***
Resource    ../../imports/package.resource
Variables    ../../element/overview/overview_element.py

*** Keywords ***
Visualizar Produtos
    [Arguments]    ${nome_produto}

    ${locator_produto}=    Set Variable    
    ...    //*[contains(@class, "cart_list")]//*[contains(text(), "${nome_produto}")]

    Wait Until Element Is Visible    ${locator_produto}

Retorna Valor E Taxa Do Produto
    ${preco_item_element}=    
    ...    Get Text    
    ...    ${OVERVIEW_LABEL_PRECE_ITEM}

    ${partes}=    Split String    ${preco_item_element}    ${SPACE}    

    ${preco_item}=    Get From List    ${partes}    -1        

    ${tax_item_element}=    
    ...    Get Text    
    ...    ${OVERVIEW_LABEL_PRECE_TAX_ITEM}    

    ${partes}=    Split String    ${tax_item_element}    ${SPACE}

    ${tax_item}=    Get From List    ${partes}    -1

    RETURN    ${preco_item}    ${tax_item}

Visualizar E Validar Preço Total
    [Arguments]    ${total_esperado}

    Wait Until Page Contains    ${total_esperado}

Visualizar Mensagem De Sucesso De Compra
    Wait Until Page Contains    Thank you for your order!

Botão Finish
    Wait Until Element Is Visible    ${OVERVIEW_BTN_FINISH}
    Scroll Element Into View    ${OVERVIEW_BTN_FINISH}       
    Click Button    ${OVERVIEW_BTN_FINISH}