//
//  WeatherAppApp.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import SwiftUI

@main
struct WeatherApp: App {
    
    @StateObject private var favoritesVM = FavoritesViewModel()
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(favoritesVM)
        }
    }
}
