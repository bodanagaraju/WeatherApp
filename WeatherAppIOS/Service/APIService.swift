//
//  APIService.swift
//  WeatherAppIOS
//
//  Created by Nagaraju Boda on 07/08/25.
//

import Foundation

class APIService {
    enum APIError: Error {
        case invalidURL
        case invalidResponse
        case invalidData
    }
    
    private let apiKey = "fd7b2378bec4db61ac79d042c54041d9" // Replace with your OpenWeatherMap API key
    private let baseURL = "https://api.openweathermap.org/data/2.5/weather"
    private let artificialDelay: TimeInterval = 2.0 // 2 seconds delay

    func fetchWeather(for city: String) async throws -> WeatherResponse {
        
        try await Task.sleep(nanoseconds: UInt64(artificialDelay * 1_000_000_000))

        guard let url = URL(string: "\(baseURL)?q=\(city)&appid=\(apiKey)") else {
            throw APIError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw APIError.invalidResponse
        }
        
        do {
            return try JSONDecoder().decode(WeatherResponse.self, from: data)
        } catch {
            throw APIError.invalidData
        }
    }
}
