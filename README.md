# README

Prueba de Karate para agregar mascotas



## Complementos

|**Intellij**|**Java**|**Gradle**|
| :----: | :----: | :----:  |
|[<img width="50" height="50" src="https://cdn.iconscout.com/icon/free/png-128/intellij-idea-569199.png">](https://www.jetbrains.com/es-es/idea/download/#section=windows)|[<img height="60" src="https://www.oracle.com/a/ocom/img/cb71-java-logo.png">](https://www.oracle.com/java/technologies/javase/javase-jdk8-downloads.html)|[<img height="50" src="https://gradle.org/images/gradle-knowledge-graph-logo.png?20170228">](https://gradle.org/releases/)|
> **NOTA**:
> * Una vez obtenido Intellij es necesario instalar los plugins de Gherkin y Cucumber. (*[Guia de instalación plugins en intellij](https://www.jetbrains.com/help/idea/managing-plugins.html)*)
>

## Modificación del codigo

- Para realizar modificaciones al codigo del proyecto. realizar los siguientes pasos:


	 1. Importar el proyecto desde IntelliJ IDE bajo la estructura de un proyecto Gradle existente
	 2. Configurar JRE System Library con JavaSE-1.8
	 3. Configurar la codificación a UTF-8 al proyecto una vez sea importado

## Comandos

Para ejecutar todos los features por linea de comandos
```bash
  ./gradlew clean test 
```

Para ejecutar todos los escenarios que contengan un tag especifico
```bash
  ./gradlew clean test "-Dkarate.options=--tags @PetStore"
```
o con boton derecho en run en UsersRunner ubicada en la carpeta users dentro de test/java/examples/users

## Documentacion
Reportes de karate
el reporte se obtiene en la ruta **target/karate-reports/karate_summary.html**