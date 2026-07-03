<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
 <%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<c:set var="datos" value="Ana, Lopez, Directora, 75000"/>
	
	<c:set var="datosArray" value="${fn:split(datos, ',')}"/>
	
	${datosArray[0]}</br>
	${datosArray[1]}</br>
	${datosArray[2]}</br>
	${datosArray[3]}</br>
	
	<c:set var="arrayUnido" value="${fn:join(datosArray, ' *-/ ' )}"/>
	
	${arrayUnido}

</body>
</html>