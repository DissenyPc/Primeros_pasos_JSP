<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>

<body>
<form name="Formulario_Compra" action="Lista_Compra.jsp">
 
  <p>Artículos a comprar:</p>
  <p>
    <label>
      <input type="checkbox" name="articulos" value="agua " >
      Agua </label>
    <br>
    <label>
      <input type="checkbox" name="articulos" value="leche" >
      Leche </label>
    <br>
     <label>
      <input type="checkbox" name="articulos" value="pan" >
      Pan </label>
    <br>
     <label>
      <input type="checkbox" name="articulos" value="mazanas" >
      Manzanas </label>
    <br>
     <label>
      <input type="checkbox" name="articulos" value="carne" >
      Carne </label>
      <br>
       <label>
      <input type="checkbox" name="articulos" value="pescado" >
      Pescado </label>
  </p>
  <p>
    <input type="submit" name="button" id="button" value="Enviar al carrito">
    <br>
  </p>
</form>

<h2> Carro de la compra:</h2>

<ul>

<%

List<String> ListaElementos= (List<String>)session.getAttribute("miSesion");



if ( ListaElementos == null) {
	
	ListaElementos = new ArrayList<String>();
	
	session.setAttribute("miSesion", ListaElementos);
}



String[] elememtos = request.getParameterValues("articulos");

if (elememtos!=null) {
	
	for(String elemenTemp : elememtos) {
		
		//out.println("<li>" + elemenTemp + "</li>");
		
		ListaElementos.add(elemenTemp);
		
	}
	
 }

for (String listCom : ListaElementos) {
	
	
	out.println("<li>" + listCom + "</li>");
}

//response.sendRedirect("Lista_Compra.jsp"); esto falla para reiniciar el formulario

%>

</ul>


</body>

</html>