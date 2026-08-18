*** Settings ***
Resource    ../resources/pages/login/login_pages.resource
Resource    ../resources/pages/products/products_pages.resource
Resource    ../resources/pages/cart/cart_pages.resource
Resource    ../resources/pages/checkout/checkout_pages.resource
Resource    ../resources/pages/overview/overview_pages.resource
Variables    ../data/env.py

Suite Setup    
...    Run Keywords    
...    Abrir Novo Browser    url=https://www.saucedemo.com/    
...    AND    Preencher Usuário    usuario=${USUARIO_PADRAO}
...    AND     Preencher Senha    senha=${SENHA_PADRAO}    
...    AND     Botão Realizar Login    

Suite Teardown    Fechar Navegador

Test Tags               allure.layer:ui    allure.epic:products

Name    Products

*** Test Cases ***
CT01 - Realizar Compra De Produto Com Sucesso
    [Documentation]    
    ...    Visualiza e valida fluxo de compras.
    [Tags]
    ...    allure.story:compra_com_sucesso
    ...    allure.severity:critical
    ...    allure.issue:https://www.atlassian.com/br/software/jira/templates/scrum

    Visualizar Tela Inicial De Produtos
    Adicionar Item Ao Carrinho De Compras    produto=Sauce Labs Backpack

    Botão Carrinho De Compras

    Visualizar Produtos No Carrinho    nome_produto=Sauce Labs Backpack
    Botão Checkout

    Preencher Informações De Checkout    

    Visualizar Produtos    nome_produto=Sauce Labs Backpack

    #Captura os valores de preço e taxa do produto
    ${preco_produto}    ${tax_produto}=    Retorna Valor E Taxa Do Produto

    ${total}=    Calcular Preco Total E Validar    item_total=${preco_produto}    tax=${tax_produto}

    Visualizar E Validar Preço Total    total_esperado=${total}

    Botão Finish

    Visualizar Mensagem De Sucesso De Compra
