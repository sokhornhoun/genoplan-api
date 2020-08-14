class Rack::Attack
  throttle('limit logins per ip level 1', limit: 5, period: 20.seconds) do |req|
    if req.path == '/api/v1/auth/sign_in' && req.post?
      req.ip
    end
  end

  throttle('limit logins per ip level 2', limit: 100, period: 1.hour) do |req|
    if req.path == '/api/v1/auth/sign_in' && req.post?
      req.ip
    end
  end
end
