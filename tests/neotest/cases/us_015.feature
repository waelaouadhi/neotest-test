Feature: US-015 Add product to cart
  As a shopper, I want to add products to my cart, so that I can purchase them.

  # User is logged in as standard_user and is on the products page with an empty cart
  Scenario: Clicking Add to cart changes the button to Remove
    Given I navigate to the base URL "{{BASE_URL}}"
    And I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I click the Add to cart button on the Sauce Labs Backpack tile
    Then the button on the Sauce Labs Backpack tile changes its label to Remove

  # User is logged in as standard_user and is on the products page with an empty cart
  Scenario: Cart badge increments by one when a product is added
    Given I navigate to the base URL "{{BASE_URL}}"
    And I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I click the Add to cart button on the Sauce Labs Backpack tile
    Then the cart icon badge shows 1

  # User is logged in as standard_user and is on the products page with an empty cart
  Scenario: Adding three different products shows a badge of 3
    Given I navigate to the base URL "{{BASE_URL}}"
    And I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I click the Add to cart button on the Sauce Labs Backpack tile
    Then the cart icon badge shows 1
    When I click the Add to cart button on the Sauce Labs Bike Light tile
    Then the cart icon badge shows 2
    When I click the Add to cart button on the Sauce Labs Bolt T-Shirt tile
    Then the cart icon badge shows 3

  # The user is signed in as the standard user on the products page and the cart is empty.
  Scenario: Adding the same product twice does not increase the badge beyond one
    Given I navigate to https://www.saucedemo.com
    And I enter the standard username and the password, then press Login "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I click the Add to cart button on the Sauce Labs Backpack tile
    Then the cart icon badge shows 1 and the Sauce Labs Backpack tile button reads Remove
    When I locate the Sauce Labs Backpack tile button
    Then the button reads Remove and is the only control for that product; no second Add to cart button exists for the Sauce Labs Backpack
    When I observe the cart icon badge
    Then the badge still shows 1, not 2
