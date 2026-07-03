<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<h1 style="text-aling:center">Agencia de Viajes</h1>

<%

	//Valor por defecto
	
	String ciudad_favorita= "Madrid";

	// lee la cookie
	
	Cookie[] lasCookies=request.getCookies();
	
	// Buscar las preferencias en este caso la ciudad favorita.
	
	if(lasCookies!=null) {
		
		for (Cookie cookie_temporal: lasCookies) {
			
			if ("agencia_viajes.ciudad_favorita".equals(cookie_temporal.getName())) {
				
				ciudad_favorita=cookie_temporal.getValue();
				
				break; // nos salimos del for si encuentra
			}
			
		}
	}

%>

<h3>Vuelos a <%= ciudad_favorita %></h3>

<p>Esto es un texto de ejemplo que deberia salir de una base de datos para mostrar ofertas u otra cosa</p>

<h3>Hoteles a <%= ciudad_favorita %></h3>

<p>Esto es un texto de ejemplo que deberia salir de una base de datos para mostrar ofertas u otra cosa</p>

<h3>Restaurantes a <%= ciudad_favorita %></h3>

<p>Esto es un texto de ejemplo que deberia salir de una base de datos para mostrar ofertas u otra cosa</p>

<h3>Expectaculos a <%= ciudad_favorita %></h3>

<p>Esto es un texto de ejemplo que deberia salir de una base de datos para mostrar ofertas u otra cosa</p>



</body>
</html>