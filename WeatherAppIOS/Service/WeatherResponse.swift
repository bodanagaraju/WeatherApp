//
//  WeatherResponse.swift
//  WeatherAppIOS
//
//  Created by Nagaraju Boda on 07/08/25.
//

import Foundation

struct WeatherResponse: Codable {
    let name: String
    let main: Main
    let weather: [Weather]
    
    struct Main: Codable {
        let temp: Double
    }
    
    struct Weather: Codable {
        let id: Int
        let main: String
        let description: String
    }
}

enum WeatherCondition: String, CaseIterable {
    case clear = "Clear"
    case clouds = "Clouds"
    case rain = "Rain"
    case thunderstorm = "Thunderstorm"
    case snow = "Snow"
    case drizzle = "Drizzle"
    case mist = "Mist"
    case smoke = "Smoke"
    case haze = "Haze"
    case fog = "Fog"
    case sand = "Sand"
    case dust = "Dust"
    case ash = "Ash"
    case squall = "Squall"
    case tornado = "Tornado"
    
    var iconName: String {
        switch self {
        case .clear: return "sun.max"
        case .clouds: return "cloud"
        case .rain: return "cloud.rain"
        case .thunderstorm: return "cloud.bolt.rain"
        case .snow: return "snow"
        case .drizzle: return "cloud.drizzle"
        default: return "questionmark"
        }
    }
}
