Feature: Flujo registrar nuevo usuario

  @CP001
  Scenario: Registrar nuevo usuario
    * def body = read('classpath:resources/json/auth/bodyRegister.json')
    * def authToken = "161|gLTSveTBJXcFBfRdJUyfGaAQBqcnEtSUdCJKBKSb"
    Given url urlBase
    And path "/api/register"
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request body
    When method post
    Then status 200
    And match response.access_token != null

  @CP002
  Scenario: Registrar nuevo usuario con email ya registrado
    * def body = read('classpath:resources/json/auth/bodyRegister.json')
    * def authToken = "161|gLTSveTBJXcFBfRdJUyfGaAQBqcnEtSUdCJKBKSb"
    Given url urlBase
    And path "/api/register"
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request body
    When method post
    Then status 500
    And match response.email[0] == "The email has already been taken."

  @CP003
  Scenario Outline: Validacion de usuario
    * def body = read('classpath:resources/json/auth/bodyRegister.json')
    * def authToken = "161|gLTSveTBJXcFBfRdJUyfGaAQBqcnEtSUdCJKBKSb"
    Given url urlBase
    And path "/api/register"
    And header Content-Type = 'application/json'
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request body
    When method post
    Then status 500
    And match response.email[0] == errorMessage

    Examples:
      | email    | errorMessage                      |
      | name     | The name field is required.       |
      | email    | The email has already been taken. |
      | password | The password field is required.   |

