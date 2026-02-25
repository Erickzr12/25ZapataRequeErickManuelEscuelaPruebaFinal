@store
Feature: Store API Automation

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def orderId = Math.floor(Math.random() * 100000)

  # ========================
  # ✅ HAPPY PATH
  # ========================

  @happy
  Scenario: Create order successfully
    Given path 'store', 'order'
    And request
    """
    {
      "id": #(orderId),
      "petId": 10,
      "quantity": 1,
      "shipDate": "2026-02-22T00:00:00.000Z",
      "status": "placed",
      "complete": true
    }
    """
    When method post
    Then status 200
    And match response.id == orderId
    And match response.status == 'placed'

  @happy
  Scenario: Get existing order
    Given path 'store', 'order', orderId
    When method get
    Then status 200
    And match response.id == orderId
    And match response.petId == 10

  @happy
  Scenario: Delete existing order
    Given path 'store', 'order', orderId
    When method delete
    Then status 200

  @happy
  Scenario: Verify deleted order
    Given path 'store', 'order', orderId
    When method get
    Then status 404

  @happy
  Scenario: Get inventory
    Given path 'store', 'inventory'
    When method get
    Then status 200
    And match response == '#object'


  # ========================
  # ❌ UNHAPPY PATH
  # ========================

  @unhappy
  Scenario: Get non-existing order
    Given path 'store', 'order', 0
    When method get
    Then status 404

  @unhappy
  Scenario: Create order with empty payload
    Given path 'store', 'order'
    And request {}
    When method post
    Then status 400