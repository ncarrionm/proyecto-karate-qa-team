Feature: Flujo de autenticación usuario - LOGIN

  @LOGIN
  Scenario:  CP001 - Login exitoso
    * def bodyLogin = read('classpath:resources/json/auth/bodyLogin.json')

    Given url urlBase
    And path "/api/login"
    And header Content-Type = 'application/x-www-form-urlencoded'
    And header Accept = 'application/json'
    And form field email = bodyLogin.email
    And form field password = bodyLogin.password
    When method post
    Then status 200
    And match response.access_token != null

    * def accessToken = response.access_token
    * print 'Access token NILO: ', accessToken


  Scenario Outline: CP002 - Login con múltiples credenciales
    Given url urlBase
    And path "/api/login"
    And header Content-Type = 'application/x-www-form-urlencoded'
    And header Accept = 'application/json'
    And form field email = '<email>'
    And form field password = '<password>'
    When method post
    Then status <expectedStatus>

    Examples:
      | email                         | password  | expectedStatus |
      | prueba.giru.nttdata@gmail.com | nilo1234  | 200            |
      | prueba02.nilo@gmail.com       | 12345678  | 200            |
      | invalid@example.com           | wrongpass | 401            |


