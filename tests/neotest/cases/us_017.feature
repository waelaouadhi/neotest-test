Feature: US-017 View cart contents
  As a shopper, I want to review my cart lines, so that I can confirm what I am about to buy.

  # User is logged in as a standard user and is on the products page
  Scenario: Cart page is titled "Your Cart" at /cart.html
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I click the cart icon in the top-right corner
    Then the browser navigates to /cart.html
    When I read the page heading and title
    Then the page is titled "Your Cart"

  # User is logged in and has added the Sauce Labs Backpack to the cart
  Scenario: Cart line shows QTY, name, description and price with quantity 1
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I click Add to cart on the Sauce Labs Backpack tile
    When I click the cart icon in the top-right corner
    Then the browser navigates to /cart.html
    When inspect the Sauce Labs Backpack cart line
    Then the line shows QTY 1, the name Sauce Labs Backpack, its description and the price {{BACKPACK_PRICE}}

  # User is logged in and has added the Sauce Labs Backpack and Sauce Labs Bike Light to the cart
  Scenario: Every cart line shows quantity 1 when multiple distinct items are in the cart
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click Add to cart on the Sauce Labs Bike Light tile
    When I click the cart icon in the top-right corner
    Then the browser navigates to /cart.html
    When inspect the QTY value of each cart line
    Then both the Sauce Labs Backpack line and the Sauce Labs Bike Light line show QTY 1

  # User is logged in and has added the Sauce Labs Backpack to the cart and is on /cart.html
  Scenario: Continue Shopping returns to the catalogue with the cart intact
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click the cart icon in the top-right corner
    When I click the Continue Shopping button
    Then the browser navigates to /inventory.html and the catalogue is displayed
    When I read the cart badge in the top-right corner
    Then the cart badge shows 1

  # User is logged in and has added the Sauce Labs Backpack to the cart and is on /cart.html
  Scenario: Checkout button starts the purchase flow
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click the cart icon in the top-right corner
    When I click the Checkout button
    Then the browser navigates to {{CHECKOUT_STEP_ONE_URL}} and the page is headed "Checkout: Your Information"

  # The user is signed in as the standard user and no items have been added to the cart.
  Scenario: Cart page with empty cart shows no cart lines
    Given I open https://www.saucedemo.com and sign in with the standard user credentials "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I confirm the cart icon in the top-right corner shows no item count badge
    Then no numeric badge is displayed on the cart icon
    When I click the cart icon in the top-right corner
    Then the browser navigates to {{CART_PAGE_URL}} and the page is titled "Your Cart"
    When inspect the cart line area of the page
    Then no cart lines (QTY, name, description, price) are listed
