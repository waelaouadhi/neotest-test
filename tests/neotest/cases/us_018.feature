Feature: US-018 Enter shipping information at checkout
  As a shopper, I want to enter my name and postal code at checkout, so that the order can be processed.

  # The standard user is signed in, the Sauce Labs Backpack is in the cart, and the browser is on the checkout information step.
  Scenario: Checkout information page shows correct heading and the three required fields
    Given I navigate to https://www.saucedemo.com
    And I enter the standard username in the Username field and the password in the Password field, then press Login "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I click Add to cart on the Sauce Labs Backpack tile
    And I click the cart icon in the top-right, then click the Checkout button
    When I read the page URL in the address bar
    Then the URL is {{CHECKOUT_STEP_ONE_URL}}
    When I read the page heading
    Then the heading reads exactly "Checkout: Your Information"
    When I locate the input field labelled First Name
    Then A First Name input field is present on the page
    When I locate the input field labelled Last Name
    Then A Last Name input field is present on the page
    When I locate the input field labelled Zip/Postal Code
    Then A Zip/Postal Code input field is present on the page with the label text exactly "Zip/Postal Code"

  # User is on the checkout information step with all fields empty
  Scenario: Submitting with First Name empty shows First Name required error
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart "{{BACKPACK_PRICE}}"
    And I open the cart and press Checkout
    When I leave First Name empty, leave Last Name and Postal Code empty, and press Continue "First Name: (empty)"
    Then the error "Error: First Name is required" is displayed
    When I check that the page did not advance
    Then the browser remains on {{CHECKOUT_STEP_ONE_URL}}

  # User is on the checkout information step
  Scenario: Submitting with First Name present and Last Name empty shows Last Name required error
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart "{{BACKPACK_PRICE}}"
    And I open the cart and press Checkout
    When I enter a first name, leave Last Name empty, leave Postal Code empty, and press Continue "First Name: Jane; Last Name: (empty); Postal Code: (empty)"
    Then the error "Error: Last Name is required" is displayed
    When I check that the page did not advance
    Then the browser remains on {{CHECKOUT_STEP_ONE_URL}}

  # User is on the checkout information step
  Scenario: Submitting with First and Last Name present and Postal Code empty shows Postal Code required error
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart "{{BACKPACK_PRICE}}"
    And I open the cart and press Checkout
    When I enter a first name and a last name, leave Postal Code empty, and press Continue "First Name: Jane; Last Name: Doe; Postal Code: (empty)"
    Then the error "Error: Postal Code is required" is displayed
    When I check that the page did not advance
    Then the browser remains on {{CHECKOUT_STEP_ONE_URL}}

  # User is on the checkout information step with all fields empty
  Scenario: Multiple missing fields are reported one at a time, first field first
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart "{{BACKPACK_PRICE}}"
    And I open the cart and press Checkout
    When I leave all three fields empty and press Continue "First Name, Last Name, Postal Code: (all empty)"
    Then only "Error: First Name is required" is displayed; the Last Name and Postal Code errors are not shown
