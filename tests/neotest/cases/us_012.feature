Feature: US-012 View product detail page
  As a shopper, I want to open a product's detail page, so that I can see more information about it before buying.

  # User is logged in as standard_user and is on the products page.
  Scenario: Clicking an item's name opens its detail page showing the same information in larger form
    Given I open the base URL and log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I note the name, description and price shown on the tile of 'Sauce Labs Backpack'
    Then the tile shows the name 'Sauce Labs Backpack', its description and the price {{BACKPACK_PRICE}}
    When I click the name 'Sauce Labs Backpack' on its tile
    Then the browser navigates to the product's detail page
    When inspect the detail page content "Sauce Labs Backpack"
    Then the detail page shows the product name 'Sauce Labs Backpack', its description and the price {{BACKPACK_PRICE}} in larger form than on the tile

  # User is logged in as standard_user and is on the detail page of 'Sauce Labs Backpack'.
  Scenario: Detail page provides a Back to products link that returns to the catalogue
    Given I open the base URL and log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    And I click the name 'Sauce Labs Backpack' on its tile
    When I locate the Back to products link on the detail page
    Then A link labelled 'Back to products' is visible on the detail page
    When I click the Back to products link
    Then the browser returns to the catalogue and the products page is displayed with six products listed
