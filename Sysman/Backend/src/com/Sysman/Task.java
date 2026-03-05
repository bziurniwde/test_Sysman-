package com.Sysman;
import java.sql.Timestamp;

public class Task {

	private int taskId; 
	private String description; 
	private Timestamp createdAt; 
	private Timestamp updatedAt;

	public Task() {
		
	}
	
	public Task(int taskId, String description, Timestamp createdAt, Timestamp updatedAt) 
	{ 
		this.taskId 		= taskId; 
		this.description	= description; 
		this.createdAt 		= createdAt; 
		this.updatedAt 		= updatedAt; 
	}	
	
	public int getTaskId() 	
	{ 
			return taskId; 
	} 
	
	public void setTaskId(int taskId) 	
	{ 
			this.taskId = taskId; 
	}	
	
	public String getDescription() 
	{ 
		return description; 
	}
	
	public void setDescription(String description) 
	{ 
		this.description = description;
	}
	
	public Timestamp getCreatedAt() 
	{ 
		return createdAt; 
	} 
	
	public void setCreatedAt(Timestamp createdAt) 
	{ 
		this.createdAt = createdAt; 
	}	
	
	public Timestamp getUpdatedAt() 
	{ 
		return updatedAt; 
	} 
	
	public void setUpdatedAt(Timestamp updatedAt) 
	{ 
		this.updatedAt = updatedAt; 
	}

}
