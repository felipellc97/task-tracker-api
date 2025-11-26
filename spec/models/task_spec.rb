require 'rails_helper'

RSpec.describe Task, type: :model do
  describe 'validations' do
    it 'is valid with a description' do
      task = Task.new(description: 'Test task')
      expect(task).to be_valid
    end
    
    it 'is not valid without a description' do
      task = Task.new(description: nil)
      expect(task).not_to be_valid
      expect(task.errors[:description]).to include("can't be blank")
    end
    
    it 'is not valid with an empty description' do
      task = Task.new(description: '')
      expect(task).not_to be_valid
      expect(task.errors[:description]).to include("can't be blank")
    end
  end
  
  describe 'database constraints' do
    it 'has a not null constraint on description' do
      task = Task.new(description: 'Test')
      task.save
      
      expect {
        task.update_column(:description, nil)
      }.to raise_error(ActiveRecord::NotNullViolation)
    end
  end
end
