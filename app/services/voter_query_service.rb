require "faraday"
require "json"

class VoterQueryService
  VOTER_INFO_URL = "https://www.googleapis.com/civicinfo/v2/voterinfo"

  def initialize
    @api_key     = ENV["GOOGLE_CIVIC_INFO_API_KEY"]
    @description_generator = DescriptionGeneratorService.new
  end

  def fetch(location, election_id)
    response = Faraday.get(VOTER_INFO_URL, {
      address:    "#{location} USA",
      electionId: election_id,
      key:        @api_key
    })

    data = JSON.parse(response.body)

    desc = if data["contests"].nil?
      "No current info on contests for this upcoming election. More information may be available at a later date."
    else
      @description_generator.generate(data["contests"])
    end

    election_data  = data["election"]
    links          = data.dig("state", 0, "electionAdministrationBody") || {}

    Election.new(
      election_data["id"],
      election_data["name"],
      election_data["electionDay"],
      desc,
      links
    )
  end
end
