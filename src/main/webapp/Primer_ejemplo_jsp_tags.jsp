<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
 
 	<%
	
		String alumnos[] = {"Antonio", "Jaime", "Juan", "paco"};	
 	
 		pageContext.setAttribute ("losAlumnos", alumnos);
	
	%>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%-- sin usar las tags de jsp --%>
 
	<%
	
		for (String tempAlumnos: alumnos) {
			
			out.print(tempAlumnos + "<br>");
		}
	
	%> 
	
<%-- susando las tags de jsp --%>

	<c:forEach var="tempAlumnos" items="${losAlumnos}"> 
	
		${tempAlumnos} <br/>
	
	</c:forEach>


</body>
</html>