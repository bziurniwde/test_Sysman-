package com.Sysman;
import java.util.List;

public class TestTaskDAO {

	public static void main(String[] args) 
	{
		TaskDAO dao = new TaskDAO();
		try {
			List<Task> tasks = dao.getAllTasks();
			for (Task t : tasks) 
				{ System.out.println(
						"ID: " + t.getTaskId());
				System.out.println("Descripción: " + t.getDescription()); 
				System.out.println("Creado: " + t.getCreatedAt()); 
				System.out.println("Actualizado: " + t.getUpdatedAt());
				System.out.println("---------------------------"); 
				}
			} 
		catch (Exception e) 
		{ 
			e.printStackTrace(); 
		}
	}
}


