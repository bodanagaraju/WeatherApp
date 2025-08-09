//
//  WeatherView.swift
//  WeatherAppIOS
//
//  Created by Nagaraju Boda on 07/08/25.
//

import SwiftUI

struct WeatherView: View {
    @StateObject private var viewModel = WeatherViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            ScrollView { // Wrap content in ScrollView
                VStack(spacing: 20) {
                    SearchView(searchText: $searchText) {
                        Task {
                            await viewModel.fetchWeather(for: searchText)
                        }
                    }
                    
                    if viewModel.isLoading {
                        ProgressView()
                            .padding()
                    } else if let error = viewModel.errorMessage {
                        ErrorView(message: error)
                    } else {
                        WeatherContentView(
                            cityName: viewModel.cityName,
                            temperature: viewModel.temperature,
                            condition: viewModel.weatherCondition,
                            iconName: viewModel.weatherIcon
                        )
                    }
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Weather App")
            .refreshable {
                if !viewModel.cityName.isEmpty {
                    await viewModel.fetchWeather(for: viewModel.cityName)
                }
            }
            .onAppear {
                viewModel.loadLastSearch()
                if !viewModel.cityName.isEmpty {
                    searchText = viewModel.cityName
                }
            }
        }
    }
}

//
//struct WeatherView: View {
//    @StateObject private var viewModel = WeatherViewModel()
//    @State private var searchText = ""
//    
//    var body: some View {
//        NavigationStack {
//            VStack(spacing: 20) {
//                SearchView(searchText: $searchText) {
//                    Task {
//                        await viewModel.fetchWeather(for: searchText)
//                    }
//                }
//                
//                if viewModel.isLoading {
//                    ProgressView()
//                        .padding()
//                } else if let error = viewModel.errorMessage {
//                    ErrorView(message: error)
//                } else {
//                    WeatherContentView(
//                        cityName: viewModel.cityName,
//                        temperature: viewModel.temperature,
//                        condition: viewModel.weatherCondition,
//                        iconName: viewModel.weatherIcon
//                    )
//                }
//                
//                Spacer()
//            }
//            .padding()
//            .navigationTitle("Weather App")
//            .refreshable {
//                if !searchText.isEmpty {
//                    await viewModel.fetchWeather(for: searchText)
//                }
//            }
//            .onAppear {
//                viewModel.loadLastSearch()
//                if !viewModel.cityName.isEmpty {
//                    searchText = viewModel.cityName
//                }
//            }
//        }
//    }
//}

struct ErrorView: View {
    let message: String
    
    var body: some View {
        VStack {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 40))
                .foregroundColor(.red)
            Text(message)
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding()
        }
    }
}

struct WeatherContentView: View {
    let cityName: String
    let temperature: String
    let condition: String
    let iconName: String
    
    var body: some View {
        VStack(spacing: 20) {
            Text(cityName)
                .font(.largeTitle)
                .fontWeight(.bold)
            
            WeatherIconView(iconName: iconName, condition: condition)
            
            Text(temperature)
                .font(.system(size: 60))
                .fontWeight(.medium)
            
            Text(condition)
                .font(.title2)
        }
        .transition(.opacity)
    }
}
