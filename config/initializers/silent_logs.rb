











Rails.application.configure do
  config.middleware.insert_before Rails::Rack::Logger, Silencer::Logger, silence: [%r{^/.well-known/}] rescue nil
end
