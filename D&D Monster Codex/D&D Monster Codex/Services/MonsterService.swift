//
//  MonsterService.swift
//  D&D Monster Codex
//
//  Created by Andrew Cameron.
//

import Foundation

class MonsterService {
    func getMonsters(search: String, type: String) async throws -> MonsterResponse {
        let url: URL?
        
        if search.isEmpty {
            url = URL(string: "https://api.open5e.com/v2/creatures/?type=\(type)")
        } else {
            url = URL(string: "https://api.open5e.com/v2/creatures/?name__icontains=\(search)&type=\(type)")
        }
        
        guard let url = url else {
            throw URLError(.badURL) // Throw error instead of terminating app, for good practice
        }
        
        // Request data from URL
        let (data, _) = try await URLSession.shared.data(from: url)

        // Decode JSON data into Swift struct, after SnakeCase conversion
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let response = try decoder.decode(MonsterResponse.self, from: data)

        return response
    }
}



