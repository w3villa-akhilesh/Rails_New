Feature: User Login
  Background:
    Given a user exists with email "login@example.com" and password "secret123"

  Scenario: User logs in with correct credentials
    Given I send a POST request to "/login" with:
      | email    | login@example.com |
      | password | secret123         |
    Then the response status should be 200
    And the response should contain a "token"
