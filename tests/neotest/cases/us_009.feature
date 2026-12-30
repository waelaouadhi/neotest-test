Feature: US-009 Navigate via hamburger menu
  As a shopper, I want to use the hamburger menu to move around the store, so that I can reach the catalogue, the about page and reset the app.

  # User is logged in and is on the products page.
  Scenario: Hamburger menu contains All Items, About, Logout and Reset App State
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I click the hamburger menu icon in the top-left of the page
    Then the side menu opens and is visible
    When inspect the options listed in the open menu
    Then the menu contains the options All Items, About, Logout and Reset App State

  # The user is signed in to the store with the standard user account and is on the products page.
  Scenario: All Items menu option navigates to the inventory page
    Given I open https://www.saucedemo.com in a fresh browser session "{{STANDARD_USERNAME}}"
    And I enter the standard user name and password, then click Login "Username: {{STANDARD_USERNAME}}, Password: {{PASSWORD}}"
    When I click the hamburger menu icon in the top-left of the page
    Then the side menu opens and shows the options All Items, About, Logout and Reset App State
    When I click the All Items option in the side menu
    Then the browser navigates to {{INVENTORY_PAGE_URL}}

  # User is logged in and is on the products page.
  Scenario: About menu option navigates to the Sauce Labs site
    Given I log in as the standard user "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I click the hamburger menu icon in the top-left of the page
    Then the side menu opens
    When I click the About option
    Then the browser navigates to https://saucelabs.com/
