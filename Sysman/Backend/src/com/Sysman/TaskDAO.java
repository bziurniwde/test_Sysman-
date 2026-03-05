package com.Sysman;

import java.sql.*; 
import java.util.ArrayList; 
import java.util.List;

public class TaskDAO 
{
	private String url = "jdbc:sqlserver://localhost:1433;databaseName=Pruebas;encrypt=true;trustServerCertificate=true;"; 
	private String user = "sa";
	private String password = "Diosmeama.7";
	
	private Connection getConnection() throws SQLException 
	{ 
		
		return DriverManager.getConnection(url, user, password); 
	}
	
	public List<Task> getAllTasks() throws SQLException 
	{ 
		List<Task> tasks = new ArrayList<>(); 
		String sql = "{call TASK_PKG(?, ?, ?, ?, ?, ?, ?)}"; 
		try (Connection conn = getConnection(); 
			CallableStatement stmt = conn.prepareCall(sql)) 
			{
				stmt.setString(1, "GET_ALL_TASKS");
				stmt.setNull(2, Types.NVARCHAR);
				stmt.setNull(3, Types.NVARCHAR);
				stmt.setNull(4, Types.BIT);
					
				stmt.registerOutParameter(5, Types.INTEGER);
				stmt.registerOutParameter(6, Types.INTEGER);
				stmt.registerOutParameter(7, Types.NVARCHAR);
				
				boolean hasResult = stmt.execute();
				if (hasResult) 
				{
					try (ResultSet rs = stmt.getResultSet())
					{ 
						while (rs.next()) 
						{ 
							Task t = new Task(); 						
							t.setTaskId(rs.getInt("TASK_ID")); 
							t.setDescription(rs.getString("DESCRIPTION")); 
							t.setCreatedAt(rs.getTimestamp("CREATED_AT")); 
							t.setUpdatedAt(rs.getTimestamp("UPDATED_AT")); 
							tasks.add(t); 
						} 
					} 
				}
				int errorNumber = stmt.getInt(6);
				String errorMessage = stmt.getString(7); 
				
				if (errorNumber != 0) 
				{ 
					System.err.println("Error SP: " + errorMessage); 
				}
			}
			return tasks; 
		}
}


