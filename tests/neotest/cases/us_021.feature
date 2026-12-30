Feature: US-021 Cancel checkout from overview step
  As a shopper, I want to cancel from the overview step, so that I can return to browsing the catalogue.

  # User is logged in as a standard user, has at least one item in the cart, and is on the checkout overview page /checkout-step-two.html.
  Scenario: Cancel on checkout overview returns user to catalogue, not cart
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I add the Sauce Labs Backpack to the cart
    And I open the cart and press Checkout
    And I enter valid shipping information and press Continue "First Name: NEEDS_DATA: first name for shipping; Last Name: NEEDS_DATA: last name for shipping; Postal Code: NEEDS_DATA: postal code for shipping"
    When I press the Cancel button on the checkout overview page
    Then the browser navigates to /inventory.html (the catalogue) and the URL does not contain /cart.html
    When I verify the page heading
    Then the page is titled 'Products' and lists six products
