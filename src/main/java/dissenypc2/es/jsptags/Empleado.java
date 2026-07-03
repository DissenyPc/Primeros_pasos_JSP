package dissenypc2.es.jsptags;

public class Empleado {
	
	private String Nombre, Apellido, Puesto;
	
	private double Salario;
	
	public Empleado(String nombre, String apellido, String puesto, double salario) {
		super();
		Nombre = nombre;
		Apellido = apellido;
		Puesto = puesto;
		Salario = salario;
	}

	public String getNombre() {
		return Nombre;
	}

	public void setNombre(String nombre) {
		Nombre = nombre;
	}

	public String getApellido() {
		return Apellido;
	}

	public void setApellido(String apellido) {
		Apellido = apellido;
	}

	public String getPuesto() {
		return Puesto;
	}

	public void setPuesto(String puesto) {
		Puesto = puesto;
	}

	public double getSalario() {
		return Salario;
	}

	public void setSalario(double salario) {
		Salario = salario;
	}
	
	

}
