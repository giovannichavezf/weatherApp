//
//  WeatherService.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import Foundation

final class WeatherService {
    
    static let shared = WeatherService()
    private init() {}
    
    func fetchWeather(for query: String) async throws -> WeatherResponse {
        
        let urlString = "https://api.weatherapi.com/v1/current.json?key=\(Config.apiKey)&q=\(query)&aqi=no"
        
        guard let url = URL(string: urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "") else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}
