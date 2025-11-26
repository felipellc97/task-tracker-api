require 'rails_helper'

RSpec.describe "Tasks API", type: :request do
  describe "POST /tasks" do
    context "with valid parameters" do
      it "creates a new task" do
        expect {
          post '/tasks', params: { task: { description: 'Buy groceries' } }
        }.to change(Task, :count).by(1)
      end
      
      it "returns the created task" do
        post '/tasks', params: { task: { description: 'Buy groceries' } }
        
        expect(response).to have_http_status(:created)
        json = JSON.parse(response.body)
        expect(json['description']).to eq('Buy groceries')
        expect(json['id']).to be_present
      end
    end
    
    context "with invalid parameters" do
      it "does not create a task without description" do
        expect {
          post '/tasks', params: { task: { description: '' } }
        }.not_to change(Task, :count)
      end
      
      it "returns error messages" do
        post '/tasks', params: { task: { description: '' } }
        
        expect(response).to have_http_status(:unprocessable_entity)
        json = JSON.parse(response.body)
        expect(json['errors']).to include("Description can't be blank")
      end
      
      it "does not create a task without description parameter" do
        expect {
          post '/tasks', params: { task: { description: nil } }
        }.not_to change(Task, :count)
      end
    end
  end
  
  describe "GET /tasks" do
    it "returns all tasks ordered by creation time (newest first)" do
      task1 = Task.create!(description: 'First task')
      sleep 0.01 # Ensure different timestamps
      task2 = Task.create!(description: 'Second task')
      sleep 0.01
      task3 = Task.create!(description: 'Third task')
      
      get '/tasks'
      
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      
      expect(json.length).to eq(3)
      expect(json[0]['description']).to eq('Third task')
      expect(json[1]['description']).to eq('Second task')
      expect(json[2]['description']).to eq('First task')
    end
    
    it "returns an empty array when no tasks exist" do
      get '/tasks'
      
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json).to eq([])
    end
    
    it "includes task id in the response" do
      task = Task.create!(description: 'Test task')
      
      get '/tasks'
      
      json = JSON.parse(response.body)
      expect(json[0]['id']).to eq(task.id)
      expect(json[0]['description']).to eq('Test task')
    end
  end
end
