Feature: Demoblaze API Testing

Background:
  * def urlBase = 'https://api.demoblaze.com/'
  * def random = "Henry" + Math.floor(Math.random() * 1000)

  Scenario Outline: Crear un nuevo usuario (POST)
    And def post =
  	"""
  	{
    	"username": "#(random)",
    	"password": <password>
  	}
  	"""
    And url urlBase + 'signup'
    And request post
    When method POST
    Then status 200'
    And match response == "\"\"\n"
    Examples:
      | read('classpath:data/signup.csv') |


  Scenario: Intentar crear un usuario ya existente (POST)
    Given url urlBase + 'signup'
    And request read('classpath:data/signup.json')
    When method POST
    Then status 200
    And match response.errorMessage == 'This user already exist.'

  Scenario: Usuario y password correcto en login
    Given url urlBase + 'login'
    And request read('classpath:data/login.json')
    When method POST
    Then status 200
    And match response.Auth_token ==

  Scenario Outline: <Escenario>
    And def post =
  	"""
  	{
    	"username": "<username>",
    	"password": "<password>"
  	}
  	"""

    Given url urlBase + 'login'
    And request post
    When method POST
    Then status 200
    And match response.errorMessage == "<errorMessage>"
    Examples:
      | read('classpath:data/login.csv') |

