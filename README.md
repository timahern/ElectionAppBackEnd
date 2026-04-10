# Election Prep - Backend

A Rails API that returns upcoming U.S. elections relevant to a given address, with AI-generated descriptions of each election's contests.

## Tech Stack

- Ruby 3.4.9 / Rails 8.1
- Google Civic Information API
- OpenAI API (gpt-4o-mini)
- Faraday (HTTP client)
- SQLite3

## How It Works

1. Fetches all upcoming U.S. elections from the Google Civic Info API
2. Resolves the user's address into OCD division IDs (geographic identifiers)
3. Filters elections down to those relevant to the user's location
4. For each matching election, fetches detailed voter info (contests, candidates, ballot measures)
5. Sends contest data to GPT-4o-mini to generate a plain-English description
6. Returns a JSON array of election objects to the frontend

## API

### `GET /elections`

**Query params (all required):**

| Param   | Description         |
|---------|---------------------|
| `zip`   | ZIP code            |
| `state` | State abbreviation  |
| `city`  | City name           |
| `line1` | Street address      |

**Example:**
```
GET /elections?zip=22101&state=VA&city=McLean&line1=1600+Chain+Bridge+Rd
```

**Response:**
```json
[
  {
    "eID": "9000",
    "name": "Virginia General Election",
    "date": "2025-11-04",
    "description": "This election includes contested races for...",
    "links": {
      "electionInfoUrl": "https://...",
      "registrationUrl": "https://..."
    }
  }
]
```

## Getting Started

### Prerequisites

- Ruby 3.4.9
- Bundler
- A [Google Civic Information API key](https://developers.google.com/civic-information/docs/using_api)
- An [OpenAI API key](https://platform.openai.com/api-keys)

### Installation

```bash
bundle install
```

### Environment Variables

Create a `.env` file in the project root:

```
GOOGLE_CIVIC_INFO_API_KEY=your_google_civic_api_key
GPT_API_KEY=your_openai_api_key
```

### Running

```bash
rails db:create db:migrate
rails server
```

Server starts at `http://127.0.0.1:3000`.

## Frontend

This backend is built to work with the [Election Prep frontend](https://github.com/timahern/ElectionAppFrontEnd).
