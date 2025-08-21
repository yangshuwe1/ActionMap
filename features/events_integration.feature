Feature: Events Page Integration
  As a user
  I want to browse and filter events
  So that I can find events in specific locations

  Background:
    Given I am on the events page
    And there are events in the system

  Scenario: View events index page
    Then I should see "Events" as the page title
    And I should see the events filter form
    And I should see the events table
    And I should see the "Add New Event" button
    And I should see the "Reset Filters" button

  Scenario: View events table structure
    Then I should see the following table headers:
      | # | Name | State | County | Start Time | End Time | Description | Link |
    And each event row should have a "View" button

  Scenario: Filter events by state only
    When I select "California" from "state"
    And I choose "State Only" filter
    And I click "Filter by State"
    Then I should see events filtered by California
    And the URL should contain "filter-by=state-only"
    And the URL should contain "state=CA"

  Scenario: Filter events by county
    When I select "California" from "state"
    And I choose "County" filter
    And I select "Select a county" from "county"
    And I click "Filter by State"
    Then I should see events filtered by California
    And the URL should contain "filter-by=county"
    And the URL should contain "state=CA"

  Scenario: Reset filters
    Given I have filtered events by state
    When I click "Reset Filters"
    Then I should see all events
    And the filter form should be reset to defaults

  Scenario: View individual event details
    When I click "View" for the first event
    Then I should be on the event show page
    And I should see the event details
    And I should see the "Edit" button
    And I should see the "View all articles" button

  Scenario: Event details page content
    Given I am viewing an event
    Then I should see the following event information:
      | Name | Description | Location | Start Time | End Time | Time Added | Last Updated |

  Scenario: Navigate back to events list
    Given I am viewing an event
    When I click "View all articles"
    Then I should be on the events page

  Scenario: No events found with filters
    When I select "Alaska" from "state"
    And I choose "State Only" filter
    And I click "Filter by State"
    Then I should see "There are no events that match the filters"
    And I should not see the events table



  Scenario: County dropdown exists
    When I select "California" from "state"
    Then the county dropdown should exist
