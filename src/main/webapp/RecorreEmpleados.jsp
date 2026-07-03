<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@ page import="java.util.*, java.sql.*, dissenypc2.es.jsptags.Empleado" %>

<%

	ArrayList<Empleado> datos=new ArrayList<>();
	
	Class.forName("com.mysql.jdbc.Driver");
	
	try {
		
		Connection miConexion=DriverManager.getConnection("jdbc:mysql://localhost:3306/proyecto_jsp","root","");
		Statement miStatement=miConexion.createStatement();
		String instruccionSql="SELECT * FROM EMPLEADOS";
		ResultSet rs=miStatement.executeQuery(instruccionSql);
		while (rs.next()) {
			
			datos.add(new Empleado(rs.getString(1), rs.getString(2), rs.getString(3), rs.getDouble(4)));
			
		}
		
		rs.close();
		miConexion.close();
		
	}catch(Exception e) {
		
		out.println("Ha habido un error");
	}
	
	pageContext.setAttribute("losEmpleados", datos);

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>

	.cabecera {
	
	font-weight:bold;
	
	}

</style>

</head>
<body>

<table border=1>

	<tr class="cabecera"><td>Nombre</td><td>Apellido</td><td>Puesto</td><td>Salario</td><td>Bonus</td></tr>

	<c:forEach var="EmpTemp" items="${losEmpleados}">

	<tr>
		<td>${EmpTemp.nombre} </td>
		<td>${EmpTemp.apellido}</td>
		<td> ${EmpTemp.puesto}</td>
		<td> ${EmpTemp.salario} </td>
		<td> <c:if test="${EmpTemp.salario<60000}">5000</c:if> 
		
		<%-- No existe el else  Hay que poner otro if--%>
		
		<c:if test="${EmpTemp.salario>=60000}">0</c:if> </td> 
	</tr>

	</c:forEach>

</table>

</br>

<table border=1>

	<tr class="cabecera"><td>Nombre</td><td>Apellido</td><td>Puesto</td><td>Salario</td><td>Bonus</td></tr>

	<c:forEach var="EmpTemp" items="${losEmpleados}">

	<tr>
		<td>${EmpTemp.nombre} </td>
		<td>${EmpTemp.apellido}</td>
		<td> ${EmpTemp.puesto}</td>
		<td> ${EmpTemp.salario} </td>
		<td> 
		
			<c:choose> 
			
			<%-- Hay que usar un c:wen por cada condicion a preguntar y el 
			c:otherwise para si no coincide con ninguna de las condiciones
			o para la ultima que quede que no  necesitas poner condicion --%>
		
				<c:when test="${EmpTemp.salario<60000}">5000</c:when>
				
				<c:otherwise> 0000 </c:otherwise>
		 
			 </c:choose>
		 </td> 
	</tr>

	</c:forEach>

</table>





</body>
</html>