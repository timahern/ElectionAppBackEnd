require "faraday"
require "json"

class ElectionMapService
  ELECTIONS_URL       = "https://www.googleapis.com/civicinfo/v2/elections"
  DIVISIONS_URL       = "https://www.googleapis.com/civicinfo/v2/divisionsByAddress"

  def initialize
    @api_key      = ENV["GOOGLE_CIVIC_INFO_API_KEY"]
    @voter_query  = VoterQueryService.new
  end

  def fetch(location)
    # Step 1: get all upcoming elections
    elections_resp = Faraday.get(ELECTIONS_URL, { key: @api_key })
    all_elections  = JSON.parse(elections_resp.body).fetch("elections", [])

    # Step 2: get OCD division IDs for the user's address
    divisions_resp = Faraday.get(DIVISIONS_URL, {
      address: "#{location} USA",
      key:     @api_key
    })
    divisions_data = JSON.parse(divisions_resp.body)
    user_ocd_ids   = divisions_data.fetch("divisions", {}).keys

    # Step 3: find elections whose OCD division matches the user's, then fetch details
    all_elections
      .reject  { |e| e["name"].to_s.include?("VIP Test Election") }
      .select  { |e| user_ocd_ids.include?(e["ocdDivisionId"]) }
      .map     { |e| @voter_query.fetch(location, e["id"]).to_h }
  end
end
