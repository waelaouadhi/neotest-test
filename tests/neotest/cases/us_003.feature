Feature: US-003 Login refused when password is blank
  As a shopper, I want the login form to tell me when my password is missing, so that I know what to correct.

  # The login page is displayed and the user is logged out.
  Scenario: Login refused with blank password shows password required error
    When I enter a username in the Username field "standard_user"
    Then the Username field contains the entered username
    When I leave the Password field empty
    Then the Password field is empty
    When I press the Login button
    Then an error banner is displayed with the text "Epic sadface: Password is required"

  # The login page is displayed and the user is logged out.
  Scenario: Blank password login does not navigate to inventory page
    When I enter a username in the Username field "standard_user"
    Then the Username field contains the entered username
    When I leave the Password field empty
    Then the Password field is empty
    When I press the Login button
    Then the browser remains on the login page and the URL does not contain /inventory.html
