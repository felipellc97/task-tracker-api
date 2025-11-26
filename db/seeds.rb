# Clear existing tasks
Task.destroy_all

# Create example tasks
tasks = [
  "Complete project documentation",
  "Review pull requests",
  "Update dependencies",
  "Fix bug in authentication flow",
  "Write unit tests for new features",
  "Prepare presentation for team meeting",
  "Optimize database queries",
  "Refactor legacy code",
  "Deploy to staging environment",
  "Setup CI/CD pipeline"
]

tasks.each do |description|
  Task.create!(description: description)
  sleep 0.01 # Small delay to ensure different timestamps
end

puts "Created #{Task.count} example tasks"
