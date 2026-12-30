Feature: US-004 Generic error for unmatched credentials
  As a shopper, I want to be told that my credentials do not match any account without being told which part was wrong, so that account details are not disclosed.

  # The user is signed out and the login page is displayed at the base URL.
  Scenario: Unmatched username and password shows generic credentials error
    When I enter the username 'unknown_user_xyz' in the Username field
    Then the Username field contains 'unknown_user_xyz'
    When I enter the password 'Wrong-Pass-123!' in the Password field
    Then the Password field contains a masked value of 'Wrong-Pass-123!'
    When I press the Login button
    Then an error banner displays the message 'Epic sadface: Username and password do not match any user in this service'
    When I verify the user is not navigated to the catalogue
    Then the browser URL does not contain '/inventory.html' and the login form remains visible

  # The user is signed out and the login page is displayed at the base URL.
  Scenario: Error message does not reveal whether username or password was incorrect
    When I enter the username 'standard_user' in the Username field
    Then the Username field contains 'standard_user'
    When I enter the password 'Wrong-Pass-123!' in the Password field
    Then the Password field contains a masked value of 'Wrong-Pass-123!'
    When I press the Login button
    Then an error banner displays exactly 'Epic sadface: Username and password do not match any user in this service'
    When I read the error message and check it for any wording that identifies the username or the password as incorrect
    Then the message contains no statement that the username or the password specifically was incorrect
