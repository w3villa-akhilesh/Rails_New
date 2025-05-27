Feature: User Signup
  Scenario: New user signs up successfully
    Given I send a POST request to "/signup" with:
      | email    | test@example.com |
      | password | password123      |
    Then the response status should be 201
    And the response should contain a "token"
