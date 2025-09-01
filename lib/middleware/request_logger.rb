require 'securerandom'

class RequestLogger
  def initialize(app)
    @app = app
  end

  def call(env)
    request_id = SecureRandom.uuid
    puts "--> Request [#{request_id}] started for path: #{env['PATH_INFO']}"

    # Pass the request to the next piece of middleware in the stack
    status, headers, response = @app.call(env)

    # After the controller has done its work, add our custom header
    headers['X-Request-Id'] = request_id

    puts "<-- Request [#{request_id}] finished with status: #{status}"

    [status, headers, response]
  end
end