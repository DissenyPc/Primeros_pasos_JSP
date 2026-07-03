<html>

<body>

<h1 style="color:red">

Ejemplo declaraciones

</h1>

<%!

private int resultado;

public int metodoSuma(int num1, int num2) {
	
	resultado=num1+num2;
	
	return resultado;
	
}

public int metodoResta(int num1, int num2) {
	
	resultado=num1-num2;
	
	return resultado;
	
}

public int metodoMultiplica(int num1, int num2) {
	
	resultado=num1*num2;
	
	return resultado;
	
}


%>


El resultado de la suma es 7 y 5: <%= metodoSuma(7,5) %>

<br>

El resultado de la resta es 7 y 5: <%= metodoResta(7,5) %>

<br>

El resultado de la multiplicadion es 7 y 5: <%= metodoMultiplica(7,5) %>

<br>


</body>

</html>