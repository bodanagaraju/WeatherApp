//
//  WeatherIconView.swift
//  WeatherAppIOS
//
//  Created by Nagaraju Boda on 07/08/25.
//

import Foundation
import SwiftUI

struct WeatherIconView: View {
    let iconName: String
    let condition: String
    
    var body: some View {
        VStack {
            Image(systemName: iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .symbolRenderingMode(.multicolor)
        }
        .frame(width: 120, height: 120)
        .background(Color(.systemBackground))
        .cornerRadius(60)
        .shadow(radius: 5)
    }
}
