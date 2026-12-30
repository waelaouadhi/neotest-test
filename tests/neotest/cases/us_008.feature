Feature: US-008 Log out and end session
  As a shopper, I want to log out from the menu, so that my session ends and others cannot use the store under my visit.

  # User is logged in as standard_user and is on the products page
  Scenario: Logout from the hamburger menu returns the user to the login screen
    Given I open the base URL "{{STANDARD_USERNAME}}"
    And I log in as the standard user with a valid username and password "Username: {{STANDARD_USERNAME}}, Password: {{PASSWORD}}"
    When I open the hamburger menu in the top-left of the page
    Then the hamburger menu opens and shows the option Logout
    When I click Logout in the hamburger menu
    Then the user is returned to the login screen and the Login button is visible

  # The user is signed in as a standard user and is on the products page. The browser is not logged out from any other session.
  Scenario: Browser back button does not show the catalogue after logout
    Given I open the base URL https://www.saucedemo.com in a fresh browser.
    And I enter the standard username in the Username field. "{{STANDARD_USERNAME}}"
    And I enter the password in the Password field. "{{PASSWORD}}"
    And I click the Login button.
    And I click the hamburger menu icon in the top-left corner.
    And I click Logout in the hamburger menu.
    When I click the browser back button once.
    Then the browser navigates back in history and the page is re-rendered.
    When I observe the page displayed after the back navigation.
    Then the login screen is displayed with the Login button visible, and the page is the login screen, not the products page.
    When I check that no product tiles or product names are present on the page.
    Then no product tiles are displayed; the catalogue is not visible on the page.
