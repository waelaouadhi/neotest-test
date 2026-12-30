Feature: US-020 Review order totals before purchase
  As a shopper, I want to review my order with item total, tax and grand total, so that I know exactly what the order costs.

  # User is logged in as standard_user, the cart contains the Sauce Labs Backpack, and the user is on the checkout overview page
  Scenario: Checkout overview page is headed 'Checkout: Overview' and shows cart lines, payment and shipping information
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart
    And I open the cart and press Checkout
    And I enter valid shipping information and press Continue "NEEDS_DATA: valid First Name, Last Name and Zip/Postal Code"
    When I read the page heading
    Then the heading reads "Checkout: Overview"
    When I check the cart lines shown on the page
    Then the Sauce Labs Backpack line is listed
    When I check the payment information line
    Then the payment line shows SauceCard #31337
    When I check the shipping information line
    Then the shipping line shows Free Pony Express Delivery!

  # User is logged in as standard_user, the cart contains only the Sauce Labs Backpack, and the user is on the checkout overview page
  Scenario: Order totals for Backpack only cart are correct
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart
    And I open the cart and press Checkout
    And I enter valid shipping information and press Continue "NEEDS_DATA: valid First Name, Last Name and Zip/Postal Code"
    When I read the Item total value
    Then item total shows $29.99
    When I read the Tax value
    Then tax shows $2.40
    When I read the Total value
    Then total shows $32.39

  # User is logged in as standard_user, the cart contains the Sauce Labs Backpack and Sauce Labs Bike Light, and the user is on the checkout overview page
  Scenario: Order totals for Backpack and Bike Light cart are correct
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart
    And I add the Sauce Labs Bike Light to the cart
    And I open the cart and press Checkout
    And I enter valid shipping information and press Continue "NEEDS_DATA: valid First Name, Last Name and Zip/Postal Code"
    When I read the Item total value
    Then item total shows $39.98
    When I read the Tax value
    Then tax shows $3.20
    When I read the Total value
    Then total shows $43.18

  # The standard user is able to sign in and the catalogue lists the Sauce Labs Backpack ($29.99) and the Sauce Labs Bike Light ($9.99).
  Scenario: Tax is 8% of item total rounded to the cent and total equals item total plus tax
    Given I open https://www.saucedemo.com/ in a fresh browser session
    And I enter the standard user's username and password and press Login "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click Add to cart on the Sauce Labs Bike Light tile
    And I click the cart icon, then press Checkout
    And I enter a valid First Name, Last Name and Postal Code and press Continue "NEEDS_DATA: valid first name, last name and postal code for checkout"
    When I read the displayed Item total and the displayed Tax values from the overview page and record them
    Then item total and Tax values are visible and recorded
    When compute 8% of the recorded Item total, round it to the nearest cent, and compare it with the displayed Tax
    Then the displayed Tax equals 8% of the Item total rounded to the nearest cent
    When I add the recorded Item total and the recorded Tax and compare the sum with the displayed Total
    Then the displayed Total equals the Item total plus the Tax
