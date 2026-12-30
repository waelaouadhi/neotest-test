Feature: US-019 Cancel checkout from information step
  As a shopper, I want to cancel checkout at the information step, so that I can return to my cart.

  # User is logged in as standard_user and has at least one item in the cart, and is on the checkout information step.
  Scenario: Cancel on checkout step one returns the user to the cart
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart
    And I open the cart
    And I press Checkout to start the purchase flow
    When I press the Cancel button on the checkout information page
    Then the browser navigates to the cart page at /cart.html
    When I observe the page heading and cart contents
    Then the page is titled 'Your Cart' and still lists the Sauce Labs Backpack with quantity 1
