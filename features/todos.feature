Feature: Manage Todos
  Background:
    Given a user exists with email "todo@example.com" and password "todo123"
    And I log in with email "todo@example.com" and password "todo123"
    And I store the token

  Scenario: Create a todo
    Given I send a POST request to "/todos" with:
      | title     | Buy milk |
      | completed | false    |
    Then the response status should be 201
    And the response should contain a "title" with value "Buy milk"

  Scenario: List todos
    Given a todo "Buy bread" exists for the user
    When I send a GET request to "/todos"
    Then the response status should be 200
    And the response should contain a "title" with value "Buy bread"
