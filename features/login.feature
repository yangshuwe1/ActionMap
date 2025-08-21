Feature: Login
  As a user
  I want to access the login system
  So that I can authenticate and use protected features

  Background:
    Given I am on the events page
    And there are events in the system
    And there are representatives with news items

  Scenario: Test Login Controller
    When I visit the login page
    Then I should see the login form

  Scenario: Test Protected Pages Redirect
    When I visit the new event page directly
    Then I should be redirected to login

  Scenario: Test User Profile Access
    When I visit the user profile page
    Then I should be redirected to login

  Scenario: Test News Item Creation Access
    When I visit the new news item page directly
    Then I should be redirected to login

  Scenario: Test AJAX Functionality
    When I make an AJAX request for counties
    Then the counties action should be touched

  Scenario: Test Search Functionality
    When I visit the search page
    Then I should see the search form
