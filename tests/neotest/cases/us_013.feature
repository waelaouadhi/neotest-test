Feature: US-013 Add/remove state stays in sync between tile and detail page
  As a shopper, I want the add/remove control to match across the tile and detail page, so that I see an accurate cart state.

  # User is logged in as standard_user and is on the products page with an empty cart.
  Scenario: Item added on detail page shows Remove on tile after returning to catalogue
    Given I log in as the standard user "standard_user / secret_sauce"
    When I click the name 'Sauce Labs Backpack' to open its detail page
    Then the detail page for Sauce Labs Backpack is displayed
    When I click the 'Add to cart' button on the detail page
    Then the detail page button changes to 'Remove'
    When I click the 'Back to products' link
    Then the products page is displayed
    When I locate the tile for 'Sauce Labs Backpack' and read its button label
    Then the tile button for Sauce Labs Backpack reads 'Remove'
