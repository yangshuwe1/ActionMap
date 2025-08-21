Feature: My Events
  As a user
  I want to manage my events
  So that I can create and edit events

  Background:
    Given I am on the events page
    And there are events in the system
    And I am logged in as a user

  Scenario: Test user creation
    Then the user should be created successfully

  Scenario: Test basic functionality
    Then the user should have correct attributes
    And the events page should be accessible
