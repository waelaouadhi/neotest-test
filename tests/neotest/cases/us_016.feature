Feature: US-016 Remove product from cart
  As a shopper, I want to remove products from my cart from the catalogue or cart page, so that I only buy what I want.

  # User is logged in as standard_user, is on the products page, and has two different products in the cart so the badge shows 2.
  Scenario: Remove an item from the catalogue tile decrements the cart badge
    Given I open the base URL and log in as standard_user with password secret_sauce "standard_user / secret_sauce"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click Add to cart on the Sauce Labs Bike Light tile
    When I click Remove on the Sauce Labs Backpack tile
    Then the Backpack tile button changes back to Add to cart
    When I read the cart icon badge
    Then the cart badge shows 1

  # User is logged in as standard_user, is on the cart page, and has two different products in the cart so the badge shows 2.
  Scenario: Remove an item from a cart line decrements the cart badge
    Given I open the base URL and log in as standard_user with password secret_sauce "standard_user / secret_sauce"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click Add to cart on the Sauce Labs Bike Light tile
    And I click the cart icon
    When I click the Remove link on the Sauce Labs Backpack cart line
    Then the Backpack cart line is no longer shown and only the Bike Light cart line remains
    When I read the cart icon badge
    Then the cart badge shows 1

  # User is logged in as standard_user and the cart contains exactly one item so the badge shows 1.
  Scenario: Removing the last item from the cart hides the badge entirely
    Given I open the base URL and log in as standard_user with password secret_sauce "standard_user / secret_sauce"
    And I click Add to cart on the Sauce Labs Backpack tile
    When I click Remove on the Sauce Labs Backpack tile
    Then the Backpack tile button changes back to Add to cart
    When I observe the cart icon in the header
    Then the cart badge is not displayed at all and no badge showing 0 is visible

  # User is logged in as standard_user, is on the cart page, and the cart contains exactly one item.
  Scenario: Removing the last item from the cart page hides the badge entirely
    Given I open the base URL and log in as standard_user with password secret_sauce "standard_user / secret_sauce"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click the cart icon
    When I click the Remove link on the Sauce Labs Backpack cart line
    Then the Backpack cart line is no longer shown on the cart page
    When I observe the cart icon in the header
    Then the cart badge is not displayed at all and no badge showing 0 is visible
