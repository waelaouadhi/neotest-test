Feature: US-005 Locked-out account is informed and blocked
  As a shopper using a locked account, I want to see a clear lockout message, so that I understand why I cannot access the store.

  # User is on the login page and is not signed in.
  Scenario: Locked-out user sees lockout error banner when signing in
    When I enter {{LOCKED_OUT_USERNAME}} in the Username field
    Then the Username field contains the locked-out username
    When I enter {{PASSWORD}} in the Password field
    Then the Password field is populated (masked)
    When I press the Login button
    Then an error banner is displayed reading "Epic sadface: Sorry, this user has been locked out."
    When inspect the error banner styling
    Then the error banner is styled in the same red colour used for other login errors

  # The user is on the login page and is not signed in.
  Scenario: Locked-out user sees lockout error and is not navigated to the catalogue
    Given I open the browser at https://www.saucedemo.com
    When I enter {{LOCKED_OUT_USERNAME}} in the Username field
    Then the Username field contains the locked-out username
    When I enter {{PASSWORD}} in the Password field
    Then the Password field contains the password, masked
    When I click the Login button
    Then the error banner is displayed in red and its text is exactly {{LOCKED_OUT_ERROR_TEXT}}
    When I check the current URL
    Then the URL is still https://www.saucedemo.com/ and does not contain /inventory.html
    When I check that the login form is still visible
    Then the Username field, Password field and Login button are still displayed on the login screen
