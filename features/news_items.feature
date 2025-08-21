Feature: News Items
  As a user
  I want to view news items
  So that I can read news about representatives

  Background:
    Given I am on the representatives page
    And there are representatives with news items

  Scenario: View news items list
    When I click on the first representative
    Then I should see the representative's news items
    And I follow "View News Articles"
    And I should see the news items table

  Scenario: View individual news item
    Given I am viewing a representative's news items
    When I click on the first news item
    Then I should see the news item details
