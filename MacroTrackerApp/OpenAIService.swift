import Foundation

class NutritionAIService {

    static let shared = NutritionAIService()
    private init() {}

    func analyseMeal(_ meal: String) async throws -> MacroModel {
        guard let url = URL(string: "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent") else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue(Secrets.apiKey, forHTTPHeaderField: "x-goog-api-key")

        let body: [String: Any] = [
            "contents": [
                [
                    "role": "user",
                    "parts": [["text": "Estimate the macronutrients for: \(meal)"]]
                ]
            ],
            "tools": [
                [
                    "functionDeclarations": [
                        [
                            "name": "analyse_nutrition",
                            "description": "Return estimated macronutrients in grams for the given meal.",
                            "parameters": [
                                "type": "OBJECT",
                                "properties": [
                                    "carbs":   ["type": "INTEGER", "description": "Carbohydrates in grams"],
                                    "fats":    ["type": "INTEGER", "description": "Fat in grams"],
                                    "protein": ["type": "INTEGER", "description": "Protein in grams"]
                                ],
                                "required": ["carbs", "fats", "protein"]
                            ]
                        ]
                    ]
                ]
            ],
            "tool_config": [
                "function_calling_config": ["mode": "ANY"]
            ]
        ]

        request.httpBody = try JSONSerialization.data(withJSONObject: body)

        let (data, _) = try await URLSession.shared.data(for: request)

        guard
            let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
            let candidates = json["candidates"] as? [[String: Any]],
            let content = candidates.first?["content"] as? [String: Any],
            let parts = content["parts"] as? [[String: Any]],
            let functionCall = parts.first?["functionCall"] as? [String: Any],
            let args = functionCall["args"] as? [String: Any]
        else {
            throw NSError(domain: "NutritionAI", code: 1, userInfo: [NSLocalizedDescriptionKey: "Unexpected response from Gemini"])
        }

        let carbs   = args["carbs"]   as? Int ?? 0
        let fats    = args["fats"]    as? Int ?? 0
        let protein = args["protein"] as? Int ?? 0

        return MacroModel(fats: fats, carbs: carbs, proteins: protein)
    }
}
