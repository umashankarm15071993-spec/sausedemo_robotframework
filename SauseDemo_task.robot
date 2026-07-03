*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${browser}    Chrome
${url}    https://www.saucedemo.com/
${username}    standard_user
@{invalid_usernames}    wronguser    invalid    user1    user2
${password}    secret_sauce
${username_textfield}    id:    user-name
${password_field}    id:    password
${login_button}    name:        login-button
${cart_image}    class:    shopping_cart_link
${error_massage}    class:    error-button
${product_1}    id:    add-to-cart-sauce-labs-backpack
${product_2}    id:    add-to-cart-sauce-labs-bike-light
${product_3}    id:    add-to-cart-sauce-labs-fleece-jacket
${product_4}    id:    add-to-cart-sauce-labs-bolt-t-shirt
@{products}    ${product_1}    ${product_2}    ${product_3}    ${product_4}            
${product_1_text}    xpath=//div[@class='inventory_item_name'    and     text()='Sauce Labs Backpack']
${product_2_text}    xpath=//div[contains(text(),'Sauce Labs Bike Light')]
${product_3_text}    xpath=//div[contains(text(),'Sauce Labs Fleece Jacket')]
${product_4_text}    xpath=//div[contains(text(),'Sauce Labs Bolt T-Shirt')]
@{product_text_list}    ${product_1_text}    ${product_2_text}    ${product_3_text}    ${product_4_text}
${checkout}    name:    checkout
${checkout_firstname}    id:    first-name
${checkout_lastname}    id:    last-name
${postel_code}    id:    postal-code
${quantity}    xpath=//div[@class='cart_quantity']
${continue}    id:    continue


*** Test Cases ***
Testcase1:
    Lunching_browser_url
    Element Should Be Visible    ${cart_image}
    Close Browser


Testcase2:
      Open Browser        ${url}    ${browser}
      FOR    ${user}    IN    @{invalid_usernames}
          Input Text    ${username_textfield}    ${user}
          Input Password    ${password_field}    ${password}
          Click Element    ${login_button}
          Element Should Be Visible    ${error_massage}
          Clear Element Text    ${username_textfield}
          Clear Element Text    ${password_field}
     END
     Close Browser
     
Testcase3:
    Lunching_browser_url
    Click Element    ${product_1}
    Click Element    ${product_2}
    Click Element    ${cart_image}
    Element Should Be Visible    ${product_1_text}    ${product_2_text}
    Close Browser

Testcase4:
    Lunching_browser_url
    FOR    ${pro}    IN    @{products}
        Click Element    ${pro}
    END
    Click Element    ${cart_image}
    Click Element    ${checkout}
    Input Text      ${checkout_firstname}    uma
    Input Text    ${checkout_lastname}    shankar
    Input Text    ${postel_code}    600012
    Click Element    ${continue}
    Sleep        5s
    FOR    ${pro_text}    IN     @{product_text_list}
        Element Should Be Visible    ${pro_text}    10s
    END

    @{quantities}    Get WebElements    ${quantity}
    FOR    ${element}    IN    @{quantities}
        ${text}=    Get Text    ${element}
        Should Be Equal    ${text}    1
    END


*** Keywords ***
Lunching_browser_url
          Open Browser        ${url}    ${browser}
          Input Text    ${username_textfield}    ${username}
          Input Password    ${password_field}    ${password}
          Click Element    ${login_button}

