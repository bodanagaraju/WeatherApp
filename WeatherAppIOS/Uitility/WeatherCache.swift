//
//  WeatherCache.swift
//  WeatherAppIOS
//
//  Created by Nagaraju Boda on 07/08/25.
//

import Foundation

class WeatherCache {
    private let userDefaults = UserDefaults.standard
    private let lastCityKey = "lastSearchedCity"
    private let cacheKeyPrefix = "weatherCache_"
    private let artificialDelay: TimeInterval = 2.0 // 2 seconds delay

    func saveWeather(_ weather: WeatherResponse, for city: String) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(weather) {
            userDefaults.set(encoded, forKey: cacheKey(for: city))
            userDefaults.set(city, forKey: lastCityKey)
        }
    }
    
    func getWeather(for city: String) -> WeatherResponse? {
        if let data = userDefaults.object(forKey: cacheKey(for: city)) as? Data {
            let decoder = JSONDecoder()
            if let weather = try? decoder.decode(WeatherResponse.self, from: data) {
                return weather
            }
        }
        return nil
    }
    
    func getLastCity() -> String? {
        return userDefaults.string(forKey: lastCityKey)
    }
    
    private func cacheKey(for city: String) -> String {
        return "\(cacheKeyPrefix)\(city.lowercased())"
    }
}
