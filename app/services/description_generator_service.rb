require "openai"

class DescriptionGeneratorService
  SYSTEM_PROMPT = "Given the following \"contest\" data pulled from Google Civic Info API, " \
                  "give a roughly 2 to 5 sentence description on what this election is about, " \
                  "who is running and whats on the ballot in general."

  def initialize
    @client = OpenAI::Client.new(access_token: ENV["GPT_API_KEY"])
  end

  def generate(contest_info)
    contest_json = contest_info.is_a?(String) ? contest_info : contest_info.to_json

    response = @client.chat(
      parameters: {
        model: "gpt-4o-mini",
        messages: [
          { role: "system", content: SYSTEM_PROMPT },
          { role: "user",   content: contest_json }
        ]
      }
    )

    response.dig("choices", 0, "message", "content")
  end
end
