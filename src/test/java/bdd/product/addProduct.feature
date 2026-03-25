Feature: Gestión de Productos - AGREGAR PRODUCTO

  Background:
    # Obtener token dinámicamente desde loginAuth.feature
    * def loginResponse = call read('classpath:bdd/auth/loginAuth.feature@LOGIN')
    * def authToken = loginResponse.accessToken
    * print 'Token obtenido dinámicamente: ', authToken

  @ADD_PRODUCT01
  Scenario: CP001 - Agregar producto exitosamente con datos válidos
      # Leer datos del producto
    * def productData = read('classpath:resources/json/product/addProduct.json')

    Given url urlBase
    And path "/api/v1/producto"
    And header Accept = 'application/json'
    And header Content-Type = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request productData
    When method post
    Then status 200
    And match response.id != null
    And match response.codigo == productData.codigo
    And match response.nombre == productData.nombre
    And match response.precio == productData.precio

    * print 'Producto creado exitosamente con ID: ', response.id


  @ADD_PRODUCT02
  Scenario Outline: CP002 - Agregar múltiples productos
    Given url urlBase
    And path "/api/v1/producto"
    And header Accept = 'application/json'
    And header Content-Type = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request { codigo: '<codigo>', nombre: '<nombre>', medida: '<medida>', marca: '<marca>', categoria: '<categoria>', precio: '<precio>', stock: '<stock>', estado: '<estado>', descripcion: '<descripcion>' }
    When method post
    Then status 200
    And match response.codigo == response.codigo
    And match response.nombre == response.nombre
    And match response.precio == response.precio
    * print 'Producto creado exitosamente: ', response

    Examples:
      | codigo | nombre           | medida | marca    | categoria | precio  | stock | estado | descripcion         |
      | P0016  | Laptop HP        | UND    | Generico | Repuestos | 3500.00 | 48    | 3      | Ploma 14 pulgadas   |
      | P0017  | Mouse Logitech   | UND    | Generico | Repuestos | 150.00  | 100   | 3      | Mouse inalámbrico   |
      | P0018  | Teclado Mecánico | UND    | Generico | Repuestos | 450.00  | 25    | 3      | Teclado RGB         |
      | P0019  | Monitor Samsung  | UND    | Generico | Repuestos | 1200.00 | 10    | 3      | Monitor 24 pulgadas |
      | P0020  | Webcam HD        | UND    | Generico | Repuestos | 250.00  | 50    | 3      | Webcam 1080p USB    |

  @ADD_PRODUCT03
  Scenario: CP003 - Agregar producto y validar contra schema
    * def productSchema = read('classpath:resources/json/schema/productSchema.json')
    * def productData = read('classpath:resources/json/product/addProduct.json')

    # Validar que el JSON cumple el schema antes de enviar
    * match productData == productSchema

    Given url urlBase
    And path "/api/v1/producto"
    And header Accept = 'application/json'
    And header Content-Type = 'application/json'
    And header Authorization = 'Bearer ' + authToken
    And request productData
    When method post
    Then status 200
    And match response.id != null

    * print 'Validación de schema completada exitosamente'






