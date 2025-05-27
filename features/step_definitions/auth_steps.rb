Given('I send a POST request to {string} with:') do |path, table|
  payload = table.rows_hash
  header 'Content-Type', 'application/json'
  post path, payload.to_json
end

Then('the response status should be {int}') do |code|
  expect(last_response.status).to eq(code)
end

Then('the response should contain a {string}') do |key|
  json = JSON.parse(last_response.body)
  expect(json[key]).not_to be_nil
end

Then('the response should contain a {string} with value {string}') do |key, value|
  json = JSON.parse(last_response.body)

  if json.is_a?(Array)
    match = json.any? { |item| item[key] == value }
    expect(match).to be true
  else
    expect(json[key]).to eq(value)
  end
end


Given('a user exists with email {string} and password {string}') do |email, password|
  User.create!(email: email, password: password)
end

Given('I log in with email {string} and password {string}') do |email, password|
  post '/login', { email: email, password: password }.to_json, { 'CONTENT_TYPE' => 'application/json' }
end

Given('I store the token') do
  json = JSON.parse(last_response.body)
  @auth_token = json['token']
end
