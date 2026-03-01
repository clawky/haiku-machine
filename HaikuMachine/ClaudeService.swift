import Foundation

struct ClaudeService {

    // OpenRouter key — gives access to Claude without needing a direct Anthropic account
    private static let apiKey = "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"
    private static let model  = "anthropic/claude-3-haiku"
    private static let apiURL = URL(string: "https://openrouter.ai/api/v1/chat/completions")!

    static func generateHaiku(about topic: String) async -> String {
        var request = URLRequest(url: apiURL)
        request.httpMethod = "POST"
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("HaikuMachine", forHTTPHeaderField: "HTTP-Referer")

        let body: [String: Any] = [
            "model": model,
            "max_tokens": 120,
            "messages": [
                [
                    "role": "system",
                    "content": """
                    Je bent een haiku-dichter. Schrijf een haiku in het Nederlands over het opgegeven onderwerp.
                    Een haiku heeft precies 3 regels (5-7-5 lettergrepen).
                    Geef ALLEEN de haiku zelf — geen uitleg, geen titel, geen aanhalingstekens.
                    """
                ],
                [
                    "role": "user",
                    "content": "Schrijf een haiku over: \(topic)"
                ]
            ]
        ]

        guard let httpBody = try? JSONSerialization.data(withJSONObject: body) else {
            return "❌ Kon verzoek niet aanmaken"
        }
        request.httpBody = httpBody

        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
                let body = String(data: data, encoding: .utf8) ?? "(leeg)"
                return "❌ API-fout: \(body)"
            }

            let json = try JSONSerialization.jsonObject(with: data) as? [String: Any]
            if let choices = json?["choices"] as? [[String: Any]],
               let message = choices.first?["message"] as? [String: Any],
               let text = message["content"] as? String {
                return text.trimmingCharacters(in: .whitespacesAndNewlines)
            }

            return "❌ Onverwacht antwoord"
        } catch {
            return "❌ Fout: \(error.localizedDescription)"
        }
    }
}
