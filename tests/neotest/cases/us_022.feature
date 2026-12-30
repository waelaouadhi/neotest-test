Feature: US-022 Complete order and empty cart
  As a shopper, I want to finish my order and see a confirmation, so that I know the purchase went through.

  # User is logged in and has at least one item in the cart and is on the checkout overview page
  Scenario: Finish button opens the checkout complete page with the correct heading
    Given I open the base URL "{{STANDARD_USERNAME}}"
    And I log in as the standard user with the valid password "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart "{{BACKPACK_PRICE}}"
    And I open the cart and press Checkout
    And I enter valid shipping information and press Continue "NEEDS_DATA: valid first name, last name and postal code"
    When I press the Finish button
    Then the browser navigates to {{CHECKOUT_COMPLETE_URL}}
    When I read the page heading
    Then the page heading reads "Checkout: Complete!"

  # User has completed an order and is on the checkout complete page
  Scenario: Checkout complete page shows the thank you message and dispatch text
    Given I open the base URL "{{STANDARD_USERNAME}}"
    And I log in as the standard user with the valid password "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart "{{BACKPACK_PRICE}}"
    And I open the cart and press Checkout
    And I enter valid shipping information and press Continue "NEEDS_DATA: valid first name, last name and postal code"
    And I press the Finish button
    When I read the confirmation message below the heading
    Then the page shows "Thank you for your order!"
    When I read the dispatch message
    Then the page shows "Your order has been dispatched, and will arrive just as fast as the pony can get there!"

  # The user is signed in with the standard account and has completed an order up to the Checkout: Complete! page.
  Scenario: Back Home button is present on the checkout complete page
    Given I open the base URL https://www.saucedemo.com
    And I enter the standard username into the Username field "{{STANDARD_USERNAME}}"
    And I enter the valid password into the Password field "{{PASSWORD}}"
    And I press the Login button
    And I press the Add to cart button on the Sauce Labs Backpack tile
    And I press the cart icon
    And I press the Checkout button
    And I enter a first name in the First Name field "NEEDS_DATA: a valid first name for shipping information"
    And I enter a last name in the Last Name field "NEEDS_DATA: a valid last name for shipping information"
    And I enter a postal code in the Zip/Postal Code field "NEEDS_DATA: a valid postal code for shipping information"
    And I press the Continue button
    And I press the Finish button
    When I look for the Back Home button on the Checkout: Complete! page
    Then A Back Home button is visible on the page

  # User has completed an order from a cart containing one item
  Scenario: Cart is empty and badge is gone after completing the order
    Given I open the base URL "{{STANDARD_USERNAME}}"
    And I log in as the standard user with the valid password "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart "{{BACKPACK_PRICE}}"
    And I open the cart and press Checkout
    And I enter valid shipping information and press Continue "NEEDS_DATA: valid first name, last name and postal code"
    And I press the Finish button
    When I press the Back Home button
    Then the browser navigates to {{INVENTORY_PAGE_URL}}
    When I look at the shopping cart icon in the header
    Then the cart badge is not displayed
    When I open the cart
    Then the Your Cart page shows no item lines
