# 🧪 Proyecto de Automatización API - Demoblaze (Karate)

## 📌 Descripción

Este proyecto contiene pruebas automatizadas de los servicios REST de
Demoblaze utilizando Karate DSL.

Se validan los servicios: - Signup: https://api.demoblaze.com/signup -
Login: https://api.demoblaze.com/login

------------------------------------------------------------------------

## 🎯 Objetivo

Validar el correcto funcionamiento de los endpoints de autenticación
mediante diferentes escenarios funcionales.

------------------------------------------------------------------------

## 🧰 Tecnologías utilizadas

-   Java 17
-   Maven
-   Karate DSL
-   JUnit 5

------------------------------------------------------------------------

## 📁 Estructura del proyecto

    karate-demo/
     ├── pom.xml
     └── src
         └── test
             ├── java
             │   ├── karate-config.js
             │   └── runners/TestRunner.java
             └── resources
                 └── features/test_apis.feature

------------------------------------------------------------------------

## 🚀 Ejecución del proyecto

1.  Descargar el proyecto desde https://github.com/hvhenrym29-hvg/EJERCICIO1
2.  Abrir en IntelliJ IDEA o cualquier IDE
3.  Abrir simbolo del sistema y ubicarse en la crpeta del proyecto. Ejecutar:

``` bash
mvn clean test
```

------------------------------------------------------------------------

## 🧪 Escenarios de prueba

### ✅ Crear un nuevo usuario (Signup)

-   Entrada: username, password
-   Resultado esperado: Usuario creado exitosamente

### ⚠️ Crear usuario existente

-   Entrada: username ya registrado
-   Resultado esperado: Mensaje de error

### ✅ Login correcto

-   Entrada: credenciales válidas
-   Resultado esperado: Autenticación exitosa

### ❌ Login incorrecto

-   Entrada: credenciales inválidas
-   Resultado esperado: Error de autenticación

------------------------------------------------------------------------

## 📊 Reportes

Ruta de reportes generados:

    target/karate-reports/karate-summary.html

------------------------------------------------------------------------

## 💡 Buenas prácticas

-   Uso de Background
-   Escenarios independientes
-   Validación de respuestas

------------------------------------------------------------------------

## 👨‍💻 Autor

Henry Vargas García
