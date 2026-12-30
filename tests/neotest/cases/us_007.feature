Feature: US-007 Deep link to catalogue blocked when signed out
  As the store owner, I want unauthenticated visitors who open the catalogue URL directly to be sent to login, so that the storefront stays gated.

  # Browser is fresh and the visitor is not signed in.
  Scenario: Direct access to catalogue URL in a fresh browser redirects to login screen
    When I open the story's page "https://www.saucedemo.com/inventory.html"
    Then the browser is redirected away from /inventory.html to the login screen.
    When I observe the page currently displayed
    Then the login screen is shown with the Username and Password fields and a Login button; the catalogue (Products) is not shown.

  # Browser is fresh and the visitor is not signed in.
  Scenario: Login screen shows access-denied error when catalogue URL is opened while signed out
    When I open the story's page "https://www.saucedemo.com/inventory.html"
    Then the browser is redirected to the login screen.
    When I observe the error message banner on the login screen
    Then the login screen shows the error message "Epic sadface: You can only access '/inventory.html' when you are logged in."
