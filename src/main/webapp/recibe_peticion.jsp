<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
	
	//Leyendo formulario recivido de Formulario_envio_preferencias_viaje.html
	String ciudad_favorita= request.getParameter("ciudad_favorita");

	// Crear coockie
	
	Cookie laCookie=new Cookie("agencia_viajes.ciudad_favorita", ciudad_favorita);
	
	// vida de la cookie
	
	laCookie.setMaxAge(365*24*60*60); //un año calculado

	
	// Enviar a usuario
	
	response.addCookie(laCookie);
%>

Gracias por enviar tus preferencias

<a href="agencia_viaje.jsp"> Ir a la agencia de viajes</a>


</body>
</html>