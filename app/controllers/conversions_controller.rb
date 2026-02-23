










class ConversionsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:track_duration]

  def track_duration
    conversion = Searchjoy::Conversion.find(params[:id])
    conversion.update(duration: JSON.parse(request.body.read)["duration"])
    head :ok
        
  rescue => e
    logger.error "Search Duration Tracking Failed: #{e.message}"
    head :unprocessable_entity
  end
end

