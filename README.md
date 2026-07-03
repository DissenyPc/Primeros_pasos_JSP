# Primeros_pasos_JSP 🌐

Proyecto de aprendizaje de **Jakarta Server Pages (JSP)** desarrollado con Eclipse y Apache Tomcat. Incluye una colección de ejemplos que cubren los elementos fundamentales de JSP: scriptlets, expresiones, acciones, JSTL y manejo de formularios HTML.

## 📂 Estructura del proyecto

```
src/main/webapp/
├── saludo.jsp                          → Primera página JSP básica
├── Ejemplo Scriptlet.jsp               → Código Java embebido en JSP
├── EjemploExpresiones.jsp              → Expresiones JSP (<%= ... %>)
├── EjemploDeclaraciones.jsp            → Declaraciones de variables y métodos
├── EjemploObjetos.jsp                  → Objetos implícitos (request, session, etc.)
├── Calculos.jsp                        → Operaciones matemáticas en JSP
├── Primer_ejemplo_jsp_tags.jsp         → Custom tags y acciones JSP
├── Ejemplo_tag-function.jsp            → Funciones JSTL (fn:)
├── Lista_Compra.jsp                    → Lista dinámica con JSTL c:forEach
├── RecorreEmpleados.jsp                → Colecciones de objetos en JSP
├── RegistroPersonas.jsp                → Registro de datos de usuarios
├── Registro.jsp                        → Formulario de registro
├── Recoge_datos.jsp                    → Procesamiento de datos de formulario
├── Comprueba_usuario.jsp               → Validación de login
├── agencia_viaje.jsp                   → Formulario de preferencias de viaje
├── Formulario_envio_preferencias_viaje.html → HTML con checkboxes y selects
├── Formularioregistro.html             → Formulario de registro HTML
└── formulario_incio-sesion.html        → Formulario de login HTML
```

## ✨ Temas cubiertos

| Tema | Descripción |
|---|---|
| **Scriptlets** | Código Java dentro de `<% %>` |
| **Expresiones** | Salida de valores con `<%= %>` |
| **Declaraciones** | Variables y métodos con `<%! %>` |
| **Objetos implícitos** | `request`, `response`, `session`, `out` |
| **JSTL Core** | `c:forEach`, `c:if`, `c:out`, `c:set` |
| **JSTL Functions** | Funciones de cadena `fn:length`, `fn:toUpperCase` |
| **Formularios HTML** | GET/POST, checkboxes, selects, textareas |
| **Validación** | Comprobación de credenciales de usuario |

## 🛠️ Tecnologías

| Tecnología | Versión |
|---|---|
| Java EE / Jakarta EE | 8+ |
| Apache Tomcat | 9+ |
| JSP | 2.3 |
| JSTL | 1.2.1 |
| HTML5 | — |

## ⚙️ Configuración y ejecución

1. Importar el proyecto en **Eclipse IDE for Enterprise Java**
2. Configurar un servidor **Apache Tomcat** (9.x recomendado)
3. Asegurarse de que `javax.servlet.jsp.jstl-1.2.1.jar` está en el classpath
4. Ejecutar como *Run on Server* desde Eclipse
5. Acceder a `http://localhost:8080/Primeros_pasos_JSP/saludo.jsp`

## 📚 Conceptos aplicados

- **JSP** como tecnología de generación de contenido dinámico
- **JSTL** (JavaServer Pages Standard Tag Library)
- Procesamiento de **formularios HTML** con métodos GET y POST
- Uso de **objetos implícitos** JSP
- Integración con **Apache Tomcat** como servidor de aplicaciones

---
*Proyecto desarrollado como práctica de desarrollo web con Jakarta Server Pages (JSP).*
