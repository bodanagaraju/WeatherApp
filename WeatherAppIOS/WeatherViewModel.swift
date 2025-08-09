//
//  WeatherViewModel.swift
//  WeatherAppIOS
//
//  Created by Nagaraju Boda on 07/08/25.
//

import Foundation
import SwiftUI

class WeatherViewModel: ObservableObject {
    @Published var cityName: String = ""
    @Published var temperature: String = "--"
    @Published var weatherCondition: String = "--"
    @Published var weatherIcon: String = "questionmark"
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let apiService = APIService()
    private let cache = WeatherCache()
    
    @MainActor
    func fetchWeather(for city: String) async {
        isLoading = true
        errorMessage = nil
        
        // Check cache first
        if let cached = cache.getWeather(for: city) {
            updateUI(with: cached)
            isLoading = false
            return
        }
        
        do {
            let weather = try await apiService.fetchWeather(for: city)
            cache.saveWeather(weather, for: city)
            updateUI(with: weather)
        } catch {
            errorMessage = handleError(error)
        }
        
        isLoading = false
    }
    
    private func updateUI(with weather: WeatherResponse) {
        cityName = weather.name
        temperature = "\(Int(weather.main.temp - 273.15))°C" // Convert Kelvin to Celsius
        
        if let condition = weather.weather.first {
            weatherCondition = condition.main
            weatherIcon = WeatherCondition(rawValue: condition.main)?.iconName ?? "questionmark"
        }
    }
    
    private func handleError(_ error: Error) -> String {
        if let apiError = error as? APIService.APIError {
            switch apiError {
            case .invalidURL:
                return "Invalid city name. Please try again."
            case .invalidResponse:
                return "City not found. Please try another location."
            case .invalidData:
                return "Invalid data received from server."
            }
        } else {
            return error.localizedDescription
        }
    }
    
    func loadLastSearch() {
        if let lastCity = cache.getLastCity() {
            cityName = lastCity
            Task {
                await fetchWeather(for: lastCity)
            }
        }
    }
}
