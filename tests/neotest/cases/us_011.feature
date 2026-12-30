Feature: US-011 View fixed six-item catalogue
  As a shopper, I want to see the full product catalogue with name, blurb, price and an add button, so that I can choose what to buy.

  # User is logged in as standard_user and is on the products page.
  Scenario: Catalogue shows exactly six items on the products page
    Given I open the base URL and log in as the standard user "standard_user / secret_sauce"
    When I count the product tiles displayed in the catalogue
    Then exactly six product tiles are displayed
    When I check the page for pagination controls and a search field
    Then no pagination control and no search field are present on the catalogue

  # User is logged in as standard_user and is on the products page.
  Scenario: Each catalogue item shows the correct name and price
    Given I open the base URL and log in as the standard user "standard_user / secret_sauce"
    When I read the name and price shown on the Sauce Labs Backpack tile
    Then name is 'Sauce Labs Backpack' and price is $29.99
    When I read the name and price shown on the Sauce Labs Bike Light tile
    Then name is 'Sauce Labs Bike Light' and price is $9.99
    When I read the name and price shown on the Sauce Labs Bolt T-Shirt tile
    Then name is 'Sauce Labs Bolt T-Shirt' and price is $15.99
    When I read the name and price shown on the Sauce Labs Fleece Jacket tile
    Then name is 'Sauce Labs Fleece Jacket' and price is $49.99
    When I read the name and price shown on the Sauce Labs Onesie tile
    Then name is 'Sauce Labs Onesie' and price is $7.99
    When I read the name and price shown on the Test.allTheThings() T-Shirt (Red) tile
    Then name is 'Test.allTheThings() T-Shirt (Red)' and price is $15.99

  # User is logged in as standard_user and is on the products page.
  Scenario: Each tile displays an image, name, blurb, price and Add to cart button
    Given I open the base URL and log in as the standard user "standard_user / secret_sauce"
    When inspect each of the six product tiles for an image
    Then every tile shows a product image
    When inspect each of the six product tiles for a name, a blurb and a price
    Then every tile shows a name, a short blurb and a price
    When inspect each of the six product tiles for an Add to cart button
    Then every tile shows an Add to cart button

  # The browser is fresh and the user is not signed in.
  Scenario: Catalogue tile missing Add to cart button is detected as a layout failure
    Given I open https://www.saucedemo.com in a fresh browser
    And I sign in with the standard username and password "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I count the product tiles on the products page
    Then exactly six product tiles are shown
    When for each tile, check whether an Add to cart button is present
    Then every one of the six tiles shows an Add to cart button
    When I compare the number of tiles that show an Add to cart button with the total number of tiles
    Then the number of tiles with a button equals six, so no tile is missing its button and the layout check reports the catalogue as complete
