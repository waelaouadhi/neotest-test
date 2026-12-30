Feature: US-001 Sign in with valid credentials
  As a shopper, I want to sign in with a recognised username and the correct password, so that I can reach the product catalogue.

  # User is not signed in and is on the login page at the base URL
  Scenario: Valid standard_user credentials navigate to the products page
    When I enter 'standard_user' into the Username field "{{STANDARD_USERNAME}}"
    Then the Username field contains 'standard_user'
    When I enter 'secret_sauce' into the Password field "{{PASSWORD}}"
    Then the Password field is populated with its value masked
    When I click the Login button
    Then the browser navigates to /inventory.html

  # User has just signed in with standard_user and secret_sauce and is on /inventory.html
  Scenario: Products page is titled Products and lists six products after valid sign-in
    Given I open the login page at the base URL
    And I enter 'standard_user' into the Username field and 'secret_sauce' into the Password field, then click Login "{{STANDARD_USERNAME}} / {{PASSWORD}}"
    When I read the page title heading of the products page
    Then the page heading reads "Products"
    When I count the product tiles listed on the products page
    Then exactly six product tiles are listed
