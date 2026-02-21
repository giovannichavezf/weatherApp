//
//  FavoritesManager.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//


import Foundation

class FavoritesManager {
    
    static let shared = FavoritesManager()
    private let key = "favorites"
    
    func save(_ favorites: [LocationItem]) {
        if let encoded = try? JSONEncoder().encode(favorites) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    func load() -> [LocationItem] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([LocationItem].self, from: data)
        else { return [] }
        
        return decoded
    }
}