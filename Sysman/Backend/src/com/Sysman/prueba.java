package com.Sysman;

public class prueba {

	public static void main(String[] args) 
	{ 	
		Task t = new Task(); 
		t.setTaskId(7);
		t.setDescription("Prueba Descripcion"); 
		System.out.println("ID: " + t.getTaskId()); 
		System.out.println("Descripción: " + t.getDescription()); 
	}

}
