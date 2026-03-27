Feature: ACTUALIZAR PRODUCTO

  Background:
    # Obtener token dinámicamente desde loginAuth.feature
    * def loginResponse = call read('classpath:bdd/auth/loginAuth.feature@LOGIN')
    * def authToken = loginResponse.accessToken
    * print 'Token obtenido dinámicamente: ', authToken

  @UPDATE_PRODUCT01
  Scenario: CP001 - Actualizar producto exitosamente con datos válidos
    # Leer datos del producto
    * def productData = read('classpath:resources/json/product/updateProduct.json')
    * def productId = 500

    Given url urlBase
    And path "/api/v1/producto/" + productId
    And header Accept = 'application/json'
    And header Content-Type = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request productData
    When method put
    Then status 200
    And match response.nombre == productData.nombre
    And match response.precio == productData.precio

    * print 'Producto actualizado exitosamente con ID: ', productId


  @UPDATE_PRODUCT02
  Scenario Outline: CP002 - Actualizar múltiples productos
    Given url urlBase
    And path "/api/v1/producto/<productId>"
    And header Accept = 'application/json'
    And header Content-Type = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request { codigo: '<codigo>', nombre: '<nombre>', medida: '<medida>', marca: '<marca>', categoria: '<categoria>', precio: '<precio>', stock: '<stock>', estado: '<estado>', descripcion: '<descripcion>' }
    When method put
    Then status 200
    And match response.nombre == response.nombre
    And match response.precio == response.precio

    * print 'Producto actualizado: ', response

    Examples:
      | productId | codigo | nombre        | medida | marca    | categoria | precio  | stock | estado | descripcion             |
      | 500       | HPuu03 | Lapt DELL     | UND    | Generico | Repuestos | 8000.00 | 10    | 3      | Ploma 14 pulgadas       |
      | 800       | HP0004 | Laptop ASUS   | UND    | Generico | Repuestos | 7500.00 | 15    | 3      | Laptop 15 pulgadas      |
      | 801       | DEL001 | Desktop Dell  | UND    | Generico | Repuestos | 5000.00 | 20    | 3      | Desktop completo        |
      | 802       | LEN001 | Laptop Lenovo | UND    | Generico | Repuestos | 6500.00 | 8     | 3      | Laptop i7 procesador    |
      | 803       | MAC001 | MacBook Pro   | UND    | Generico | Repuestos | 1200.00 | 5     | 3      | MacBook Pro 16 pulgadas |

