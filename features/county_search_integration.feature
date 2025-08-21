Feature: County Click to Search Integration
  As a user viewing a state map
  I want to click on counties to search for representatives
  So that I can find representatives for any county location

  Background:
    Given I am on the state map page for "CA"
    And the page displays counties for California

  Scenario: Click county View button from table
    When I click the "View" button for "Los Angeles" county
    Then I should be redirected to the search page
    And the search should include "Los Angeles, California"
    And I should see search results

  Scenario: Click county shape on map
    When I click on the "Los Angeles" county shape on the map
    Then I should be redirected to the search page
    And the search should include "Los Angeles, California"
    And I should see search results

  Scenario: Search different county
    When I click the "View" button for "Orange" county
    Then I should be redirected to the search page
    And the search should include "Orange, California"
    And I should see search results

  Scenario: Verify search URL construction
    When I am on the state map page for "CA"
    Then the county table should have proper View links
    And the map should have county data attributes
