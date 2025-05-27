Given('a todo {string} exists for the user') do |title|
  user = User.find_by(email: 'todo@example.com')
  user.todos.create!(title: title, completed: false)
end

When('I send a {word} request to {string}') do |method, path|
  header 'Authorization', "Bearer #{@auth_token}"
  send(method.downcase, path)
end