Feature: OBTENER PRODUCTO POR ID

  Background:
    # Obtener token dinámicamente desde loginAuth.feature
    * def loginResponse = call read('classpath:bdd/auth/loginAuth.feature@LOGIN')
    * def authToken = loginResponse.accessToken
    * print 'Token obtenido dinámicamente: ', authToken

  @GET_PRODUCT01
  Scenario: CP001 - Obtener producto exitosamente por ID
    * def productId = 500

    Given url urlBase
    And path "/api/v1/producto/" + productId
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    When method get
    Then status 200
    And match response.id != null
    And match response.codigo == '#string'
    And match response.nombre == '#string'
    And match response.precio == '#string'

    * print 'Producto obtenido exitosamente: ', response

  @GET_PRODUCT02
  Scenario Outline: CP002 - Obtener productos por ID
    Given url urlBase
    And path "/api/v1/producto/<productId>"
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    When method get
    Then status 200
    And match response.id != null
    And match response.codigo == '#string'
    And match response.nombre == '#string'
    And match response.precio == '#string'

    * print 'Producto obtenido exitosamente: ', response

    Examples:
      | productId |
      | 500       |
      | 800       |
      | 801       |
      | 802       |
      | 803       |
      | 804       |
      | 805       |
      | 806       |
      | 807       |
      | 808       |

  @GET_PRODUCT03
  Scenario: CP003 - Validar estructura completa del producto contra esquema
    # Leer esquema de validación
    * def productSchema = read('classpath:resources/json/schema/getByProductSchema.json')

    * def productId = 500

    Given url urlBase
    And path "/api/v1/producto/" + productId
    And header Accept = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    When method get
    Then status 200
    # Validar estructura completa del response
    And match response == productSchema

    * print 'Producto validado exitosamente contra esquema: ', response

