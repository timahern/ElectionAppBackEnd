class ElectionsController < ApplicationController
  def index
    zip   = params[:zip].to_s.strip
    state = params[:state].to_s.strip
    city  = params[:city].to_s.strip
    line1 = params[:line1].to_s.strip

    if zip.empty? || state.empty?
      return render json: {
        error:    "Missing required query params 'zip' and/or 'state'.",
        received: params.permit!.to_h
      }, status: :bad_request
    end

    location = "#{line1} #{city} #{state} #{zip}".strip

    results = ElectionMapService.new.fetch(location)
    render json: results, status: :ok

  rescue => e
    Rails.logger.error(e.full_message)
    render json: { error: e.message }, status: :internal_server_error
  end
end
