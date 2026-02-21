//
//  FavoritesViewModel.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import Foundation

@MainActor
class FavoritesViewModel: ObservableObject {
    
    @Published var favorites: [LocationItem] = []
    
    init() {
        favorites = FavoritesManager.shared.load()
    }
    
    func toggleFavorite(_ location: LocationItem) {
        if favorites.contains(location) {
            favorites.removeAll { $0 == location }
        } else {
            favorites.append(location)
        }
        
        FavoritesManager.shared.save(favorites)
    }
    
    func isFavorite(_ location: LocationItem) -> Bool {
        favorites.contains(location)
    }
}
