<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<!-- <meta charset="UTF-8"> -->
<title>Insert title here</title>
</head>
<body>

	<%@ page import="java.sql.*" %>
	<!-- Con la line anterior nos ahorramos tener que ponerla delante de cada instruccion de sql. -->
	
	<%
	
	request.setCharacterEncoding("UTF-8"); // Importantisima para que los datos recogidos sean utf-8
	
	String nombre=request.getParameter("nombre");
	
	String apellido=request.getParameter("apellido");
	
	String usuario=request.getParameter("usuario");
	
	String contra=request.getParameter("contra");
	
	String pais=request.getParameter("pais");
	
	String tecnologias=request.getParameter("tecnologias");
	
	Class.forName("com.mysql.jdbc.Driver");
	
	try{
	
		Connection miConexion= DriverManager.getConnection("jdbc:mysql://localhost:3306/proyecto_jsp", "root", "");
	
		Statement miStatement= miConexion.createStatement();
	
		String instruccionSql="INSERT INTO USUARIOS (Nombre, Apellido, Usuario, Contrasena, Pais, Tecnologia) VALUES ('" + nombre + "','" + apellido + "','" + usuario + "','" + contra + "','" + pais + "','" + tecnologias + "')";
	
		miStatement.executeUpdate(instruccionSql);
	
		out.println("Registro realizado correctamente");
		
	}catch (Exception e) {
			
		out.println("Ha habido un error");
	}
			

	
	%>
	
	
	
</body>
</html>