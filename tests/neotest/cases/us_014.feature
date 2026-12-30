Feature: US-014 Sort catalogue by name or price
  As a shopper, I want to reorder the catalogue using a sort dropdown, so that I can find products in my preferred order.

  # User is logged in as standard_user and is on the products page.
  Scenario: Sort dropdown offers exactly four ordering options
    Given I open the base URL and log in with the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I open the sort dropdown in the top-right of the catalogue
    Then the dropdown lists exactly four options: Name (A to Z), Name (Z to A), Price (low to high) and Price (high to low)

  # The user is signed out and the browser is fresh. The standard user account is available.
  Scenario: Default catalogue ordering is Name (A to Z)
    Given I open the base URL https://www.saucedemo.com in a fresh browser
    And I enter the standard username and the password, then press Login "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I read the value currently selected in the sort dropdown in the top-right without changing it
    Then the dropdown shows "Name (A to Z)" as selected
    When I read the names of the six product tiles from first to last position
    Then the tiles are in this order: Sauce Labs Backpack, Sauce Labs Bike Light, Sauce Labs Bolt T-Shirt, Sauce Labs Fleece Jacket, Sauce Labs Onesie, Test.allTheThings() T-Shirt (Red)
    When I count the product tiles on the page
    Then exactly six product tiles are displayed, none missing or duplicated

  # User is logged in as standard_user and is on the products page with default ordering.
  Scenario: Price (low to high) lists Onesie first and Fleece Jacket last
    Given I open the base URL and log in with the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I select Price (low to high) in the sort dropdown
    Then the dropdown shows Price (low to high) as selected
    When I read the first and last product tiles in the catalogue
    Then the first tile is Sauce Labs Onesie at $7.99 and the last tile is Sauce Labs Fleece Jacket at $49.99

  # User is logged in as standard_user and is on the products page.
  Scenario: Price (high to low) orders catalogue from most to least expensive
    Given I open the base URL and log in with the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I select Price (high to low) in the sort dropdown
    Then the dropdown shows Price (high to low) as selected
    When I read the first and last product tiles in the catalogue
    Then the first tile is Sauce Labs Fleece Jacket at $49.99 and the last tile is Sauce Labs Onesie at $7.99

  # User is logged in as standard_user and is on the products page.
  Scenario: Name (Z to A) lists Test.allTheThings() T-Shirt (Red) first
    Given I open the base URL and log in with the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I select Name (Z to A) in the sort dropdown
    Then the dropdown shows Name (Z to A) as selected
    When I read the first product tile in the catalogue
    Then the first tile is Test.allTheThings() T-Shirt (Red)

  # User is logged in as standard_user and is on the products page.
  Scenario: Every sort ordering shows six tiles with none lost or duplicated
    Given I open the base URL and log in with the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I select Name (A to Z) in the sort dropdown and count the product tiles
    Then exactly six distinct product tiles are shown with no duplicates
    When I select Name (Z to A) in the sort dropdown and count the product tiles
    Then exactly six distinct product tiles are shown with no duplicates
    When I select Price (low to high) in the sort dropdown and count the product tiles
    Then exactly six distinct product tiles are shown with no duplicates
    When I select Price (high to low) in the sort dropdown and count the product tiles
    Then exactly six distinct product tiles are shown with no duplicates
