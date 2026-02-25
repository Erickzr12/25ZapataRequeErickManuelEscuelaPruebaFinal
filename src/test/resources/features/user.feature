@user
Feature: User API Automation

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def randomId = Math.floor(Math.random() * 100000)
    * def username = 'user' + randomId

  # ========================
  # ✅ HAPPY PATH
  # ========================

  @happy
  Scenario: Create user successfully
    Given path 'user'
    And request
    """
    {
      "id": #(randomId),
      "username": "#(username)",
      "firstName": "Erick",
      "lastName": "Zapata",
      "email": "erick#(randomId)@test.com",
      "password": "Test123",
      "phone": "999999999",
      "userStatus": 1
    }
    """
    When method post
    Then status 200
    And match response.message == username

  @happy
  Scenario: Get user by username
    Given path 'user', username
    When method get
    Then status 200
    And match response.username == username
    And match response.firstName == 'Erick'

  @happy
  Scenario: Update user successfully
    Given path 'user', username
    And request
    """
    {
      "id": #(randomId),
      "username": "#(username)",
      "firstName": "Erick Updated",
      "lastName": "Zapata",
      "email": "updated#(randomId)@test.com",
      "password": "Test123",
      "phone": "888888888",
      "userStatus": 1
    }
    """
    When method put
    Then status 200
    And match response.message == randomId + ''

  @happy
  Scenario: Delete user successfully
    Given path 'user', username
    When method delete
    Then status 200

  @happy
  Scenario: Verify user was deleted
    Given path 'user', username
    When method get
    Then status 404


  # ========================
  # ❌ UNHAPPY PATH
  # ========================

  @unhappy
  Scenario: Get non-existing user
    Given path 'user', 'usuario_inexistente'
    When method get
    Then status 404

  @unhappy
  Scenario: Create user with empty payload
    Given path 'user'
    And request {}
    When method post
    Then status 400

  @unhappy
  Scenario: Delete non-existing user
    Given path 'user', 'usuario_fake'
    When method delete
    Then status 404