Feature: US-010 Reset app state clears cart without signing out
  As a shopper, I want to reset the app state from the menu, so that my cart is emptied without logging me out.

  # User is logged in as standard_user and is on the products page with at least one item in the cart.
  Scenario: Reset App State empties the cart
    Given I open the base URL "https://www.saucedemo.com"
    And I log in as the standard user "standard_user / secret_sauce"
    And I click Add to cart on the Sauce Labs Backpack tile
    When I open the hamburger menu in the top-left corner
    Then the menu opens showing All Items, About, Logout and Reset App State.
    When I click Reset App State
    Then the menu closes and the page remains the products page.
    When I open the cart by clicking the cart icon
    Then the cart page titled 'Your Cart' is displayed with no line items.

  # User is logged in as standard_user, is on the products page, and the cart contains items so the badge is visible.
  Scenario: Cart badge disappears after Reset App State
    Given I open the base URL "https://www.saucedemo.com"
    And I log in as the standard user "standard_user / secret_sauce"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click Add to cart on the Sauce Labs Bike Light tile
    When I open the hamburger menu in the top-left corner
    Then the menu opens showing All Items, About, Logout and Reset App State.
    When I click Reset App State
    Then the menu closes and the cart badge is no longer displayed next to the cart icon.

  # User is logged in as standard_user and is on the products page with at least one item in the cart.
  Scenario: User remains on the signed-in catalogue after Reset App State
    Given I open the base URL "https://www.saucedemo.com"
    And I log in as the standard user "standard_user / secret_sauce"
    And I click Add to cart on the Sauce Labs Backpack tile
    When I open the hamburger menu in the top-left corner
    Then the menu opens showing All Items, About, Logout and Reset App State.
    When I click Reset App State
    Then the menu closes and the page remains the products page at /inventory.html.
    When I verify the catalogue is still shown with six products and the Products title
    Then the page is titled 'Products' and lists six products, with no login screen displayed.

  # The user is not signed in and the cart is empty (no cart badge is displayed).
  Scenario: Reset App State on an empty cart leaves the user signed in
    Given I open the base URL https://www.saucedemo.com
    And I enter the standard username in the Username field and the password in the Password field, then click Login "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I look at the cart icon in the top-right corner of the products page
    When I click the hamburger menu button in the top-left corner
    Then the menu opens showing All Items, About, Logout and Reset App State.
    When I click Reset App State
    Then the menu closes, no error message is shown, and the products page remains displayed.
    When I count the product tiles on the page
    Then six product tiles are displayed.
    When I look at the cart icon in the top-right corner of the page
    Then no cart badge is displayed next to the cart icon.
