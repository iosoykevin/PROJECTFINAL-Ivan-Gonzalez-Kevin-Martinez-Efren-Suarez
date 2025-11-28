# Proyecto-Final-Ivan-Gonzalez-Kevin-Martinez-Efren-Suarez

# Proyecto de Mensajería — Sistema MVC con Patrones de Diseño y Migración a Spring Boot

Este proyecto inició como un sistema desarrollado en Java utilizando el patrón MVC y patrones de diseño.
La nueva fase del proyecto consiste en migrar esta lógica hacia una aplicación completa con Spring Boot, incorporando capa de datos con JPA, creación de API REST, uso de Docker, despliegue en Render y manejo de ramas con Git Flow.

---

## Descripción del Proyecto  
Este proyecto implementa un **sistema de compra de productos y gestión de pedidos** basado en la arquitectura **MVC (Modelo–Vista–Controlador)**.  
El sistema permite registrar/ingresar y gestionar distintos tipos de usuarios —**Administrador**, **Cliente** y **Repartidor**—, quienes interactúan entre sí mediante pedidos y envíos.  

El objetivo es **simular una red de mensajería estructurada**, donde:  
- El **Administrador** controla y supervisa el sistema.  
- Los **Clientes** pueden crear pedidos.  
- El **Repartidor** recibe los pedidos asignados y los elimina.  

Todo el flujo está centralizado por un **Mediator**, que gestiona la comunicación y la asignación de tareas entre los distintos usuarios, manteniendo bajo acoplamiento entre clases.  
El sistema aplica principios de **orientación a objetos** y **patrones de diseño** para mantener un código limpio, reutilizable y fácilmente extensible.

---

## Lenguaje y Herramientas  
- **Lenguaje principal:** Java 
- **Entorno de desarrollo:** NetBeans  
- **Control de versiones:** Git y GitHub  
- **Arquitectura:** MVC (Modelo–Vista–Controlador)  
- **Patrones de diseño utilizados:** *Factory Method*, *Mediator*, *Facade*  

---

## Objetivo General
Construir un sistema de mensajería modular, escalable y mantenible, evolucionando la aplicación original en Java hacia una solución moderna con backend en Spring Boot y posibilidad de despliegue en la nube.

---

## Objetivos Específicos
-	Migrar el proyecto inicial a una estructura de backend con Spring Boot.
-	Implementar controladores REST y repositorios usando CrudRepository.
-	Integrar JPA para mapear entidades y gestionar la persistencia.
-	Crear la base de datos con MySQL.
-	Contenerizar la aplicación con Docker.
-	Desplegar el backend en Render.
-	Manejar el proyecto con Git Flow (main, develop, feature).
-	Preparar un frontend separado que consuma la API.

---

## Tecnologías Utilizadas
-	Java
-	Spring Boot
-	Spring Web
-	Spring Data JPA
-	MySQL
-	Docker
-	Render (para despliegue)
-	Git y GitHub
-	Git Flow
  
---

## Patrones de Diseño Utilizados en la Primera Fase (MVC)

### **Factory Method**
Se utiliza para crear instancias de los diferentes tipos de usuarios sin acoplar la creación directamente al controlador o la vista. Facilita la extensibilidad del sistema.
---
### **Mediator**
Centraliza la comunicación entre los usuarios y los pedidos, reduciendo el acoplamiento entre clases y organizando el flujo interno del sistema.
---
## **Facade**
Actúa como una puerta de entrada única para las operaciones principales del sistema. Simplifica la comunicación entre la vista y el modelo, manteniendo el orden y la separación de responsabilidades.

---

### **Modelo**
Contiene las entidades del sistema y los patrones encargados de la lógica interna.
### **Vista**
Representa la interfaz de usuario desarrollada inicialmente en NetBeans.
### **Controlador**
Coordina las acciones de la vista y las operaciones del modelo mediante el Facade.
### **Services**
Incluyen las clases que ejecutan la lógica central del sistema.

---

## Funcionamiento Básico del Sistema  

1. El **Administrador** se crea al iniciar el sistema (único).  
2. Los **Clientes** pueden registrarse usando el método `registrarUsuario`.  
3. Los **Clientes** crean pedidos que se envían al **Mediator**.  
4. El **Repartidor** visualiza los pedidos asignados automáticamente.  
5. El **Facade** sirve como intermediario entre la interfaz y la lógica del modelo.

---

## Evolución del Proyecto en la Nueva Fase
La nueva etapa del proyecto amplía la estructura original hacia un backend completo con Spring Boot:
### **REST Controller**
Exposición de la lógica a través de endpoints para ser consumidos por un frontend.
### **JPA**
Mapeo de entidades y gestión de la persistencia con MySQL.
### **CrudRepository**
Uso de repositorios genéricos para simplificar las operaciones CRUD.
### **Docker**
Contenerización de la aplicación para facilitar el despliegue.
## **Render**
Plataforma donde se realizará el despliegue final del backend.
### **Git Flow**
Organización del trabajo en ramas para un desarrollo ordenado:
-	Main
-	Develop
-	feature
  
---

## Autores del Proyecto
-	**Iván González Ordosgoitia**
-	**Kevin Martínez Martínez**
- **Efren Suárez Negrete**
