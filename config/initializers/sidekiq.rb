

Sidekiq.configure_server do |config|
  Sidekiq::Cron.configure do |cron_config|
    cron_config.cron_poll_interval = 2 
  end

  config.on(:startup) do
    schedule_file = "config/schedule.yml"
    if File.exist?(schedule_file)
      Sidekiq::Cron::Job.load_from_hash YAML.load_file(schedule_file)
    end
  end
end
