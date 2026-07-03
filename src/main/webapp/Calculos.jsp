
<%@ page import="Dissenypc.esCalculosMatematicos.*" %>

<html>

<body>

La suma de 5 y 7 es: <%= Dissenypc.esCalculosMatematicos.Calculos.metodoSuma(7,5) %> 

<!--  Si no hubieramos importado el paquete y la clase habria que poner toda la liena anterior -->

<br>

La resta de 10 y 5 es: <%= Calculos.metodoResta(10, 5) %>

<!--  Como hemos importado el paquete y la clase solo hay que poner la liena anterior -->

<br>

La multiplicación de 9 y 5 es: <%= Calculos.metodoMultiplica(9,5) %>



</body>

</html>