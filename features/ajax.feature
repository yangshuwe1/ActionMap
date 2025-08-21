Feature: AJAX
  As a user
  I want to see dynamic content loading
  So that I can interact with state and county data

  Background:
    Given I am on the events page

  Scenario: Load counties for a state
    When I select "California" from "state"
    Then I should see counties loaded for California
    And I should see "Los Angeles" in the county options
