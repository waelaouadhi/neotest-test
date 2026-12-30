Feature: US-002 Login refused when username is blank
  As a shopper, I want the login form to tell me when my username is missing, so that I know what to correct.

  # The login page is open and the Username field is empty.
  Scenario: Login with empty username does not navigate to the inventory page
    When I leave the Username field empty
    Then the Username field is empty
    When I enter a value in the Password field "{{PASSWORD}}"
    Then the Password field contains a value
    When I press the Login button
    Then the browser remains on the login page and the URL does not contain /inventory.html

  # The login page is open and both Username and Password fields are empty.
  Scenario: Username error is shown instead of password error when both fields are empty
    When I leave the Username field empty
    Then the Username field is empty
    When I leave the Password field empty
    Then the Password field is empty
    When I press the Login button
    Then the error message "Epic sadface: Username is required" is displayed and the message "Epic sadface: Password is required" is not displayed
