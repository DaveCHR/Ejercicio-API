@PetStore
Feature: Ejercicio para agregar mascotas


  Background:
    * url 'https://petstore.swagger.io/v2/'
    * configure ssl = true

  @id:1 @crearusuario
  Scenario: Agregar una mascota
    * header content-type = 'application/json'
    * def user =
      """
      {
  "id": 0,
  "category": {
    "id": 0,
    "name": "string"
  },
  "name": "doggie",
  "photoUrls": [
    "string"
  ],
  "tags": [
    {
      "id": 0,
      "name": "string"
    }
  ],
  "status": "available"
}
      """

    Given path 'pet'
    And request user
    When method post
    Then status 200
    * print response
    * def responseid = response.id

  @id:2 @BuscaMascota
  Scenario: Obtenerla mascota creada
    * call read('users.feature@crearusuario')
    Given path 'pet/'+responseid
    When method GET
    Then status 200
    * print response
    And match response.id == responseid

  @id:3 @ActualizaMascota
  Scenario: Actualiza la mascota
    * call read('users.feature@crearusuario')
#    * json entrada = read('classpath:../petStore.json')
    * header content-type = 'application/json'
    * user.id = responseid
    * def user =
      """
      {
  "id": 0,
  "category": {
    "id": 0,
    "name": "string"
  },
  "name": "Lotso",
  "photoUrls": [
    "string"
  ],
  "tags": [
    {
      "id": 0,
      "name": "string"
    }
  ],
  "status": "sold"
}
      """
    Given path 'pet'
    And request user
    When method PUT
    Then status 200
    * print response


  @id:4 @BuscaMascotaActualizada
  Scenario: Obtenerla mascota actualizada
    Given path 'pet/findByStatus?status=sold'
    When method GET
    Then status 200
    * print response
