Feature: My News Items
  As a user
  I want to manage my news items
  So that I can create and edit news items

  Background:
    Given I am on the representatives page
    And there are representatives with news items
    And I am logged in as a user

  Scenario: Test basic functionality
    When I click on the first representative
    Then I should see the representative's news items
    And I should see "View News Articles"

  Scenario: Test news items page access
    Given I am viewing a representative's news items
    Then I should see the news items table
    And I should see "Add News Article"
