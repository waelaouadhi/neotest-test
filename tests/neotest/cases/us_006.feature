Feature: US-006 Slow login for performance account still reaches catalogue
  As a QA engineer, I want performance_glitch_user to sign in successfully although slowly, so that I can write and validate wait handling.

  # User is on the login screen and is signed out
  Scenario: Performance glitch user signs in successfully and reaches the catalogue
    When I enter the performance glitch username in the Username field "{{PERFORMANCE_GLITCH_USERNAME}}"
    Then the Username field contains the performance glitch username
    When I enter the password in the Password field "{{PASSWORD}}"
    Then the Password field is populated and masked
    When I press the Login button and wait for navigation to complete
    Then the browser eventually navigates to /inventory.html
    When I observe the page title and product list
    Then the products page is displayed with the heading "Products" and six products are listed

  # The user is on the login page at https://www.saucedemo.com and is not signed in.
  Scenario: Sign-in as performance glitch user reaches the catalogue within the expected time window
    Given I open https://www.saucedemo.com in a fresh browser session
    When I enter {{PERFORMANCE_GLITCH_USERNAME}} in the Username field
    Then the Username field contains {{PERFORMANCE_GLITCH_USERNAME}}
    When I enter {{PASSWORD}} in the Password field
    Then the Password field is populated and its content is masked
    When record the current time, then press the Login button
    Then the Login button is pressed and the start time is recorded
    When I wait until the browser URL becomes {{INVENTORY_PAGE_URL}} and record the time at which it changes
    Then the URL is {{INVENTORY_PAGE_URL}}, and the elapsed time between the recorded Login press and the URL change is between 4 and 7 seconds inclusive
