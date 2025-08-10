//
//  SearchView.swift
//  WeatherAppIOS
//
//  Created by Nagaraju Boda on 07/08/25.
//

import Foundation
import SwiftUI

struct SearchView: View {
    @Binding var searchText: String
    var onSearch: () -> Void
    
    var body: some View {
        VStack {
            TextField("Enter city name", text: $searchText)
                .textFieldStyle(.roundedBorder)
                .submitLabel(.search)
                .padding()
                .onSubmit {
                    onSearch()
                }
            
            Button(action: {
                onSearch()
            }) {
                Text("Get Weather")
                    .padding(.horizontal)
            }
            .buttonStyle(.borderedProminent)
            .disabled(searchText.isEmpty)
        }
    }
}
