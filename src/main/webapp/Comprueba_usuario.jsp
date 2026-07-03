<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>


	<%@ page import="java.sql.*" %>
	<!-- Con la linea anterior nos ahorramos tener que ponerla delante de cada instruccion de sql. -->
	
	<%
	
	request.setCharacterEncoding("UTF-8"); // Importantisima para que los datos recogidos sean utf-8
	
		
	String usuario=request.getParameter("usuario");
	
	String contra=request.getParameter("contra");
	
		
	Class.forName("com.mysql.jdbc.Driver"); // Para cargar el driver aunque este dentro de las carpetas apropiadas
	
	try{
		
		
		Connection miConexion= DriverManager.getConnection("jdbc:mysql://localhost:3306/proyecto_jsp", "root", "");
		
		
		PreparedStatement c_preparada = miConexion.prepareStatement("SELECT * FROM USUARIOS WHERE USUARIO=? AND CONTRASENA=?");
		
		//PreparedStatement c_Preparada = con.prepareStatement(query,ResultSet.TYPE_SCROLL_INSENSITIVE,ResultSet.CONCUR_UPDATABLE);
		//Con esta linea podemos usar mas abajo en lugar del next() el absolute(1)
		
		c_preparada.setString(1, usuario);
		
		
		c_preparada.setString(2, contra);
		
		
		ResultSet miResulset = c_preparada.executeQuery();
		
	
		if (miResulset.next()) { 
			out.println("Usuario autorizado");
		 }else { out.println( "Los datos introducidos no soinciden con ningun usuario");
				}
 		
	}catch (Exception e) {
			
		out.println("Ha habido un error");
	}
			

	
	%>

</body>
</html>