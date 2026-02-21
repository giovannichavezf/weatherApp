//
//  LocationListViewModel.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import Foundation

@MainActor
class LocationListViewModel: ObservableObject {
    
    @Published var locations: [LocationItem] = []
    
    init() {
        loadLocations()
    }
    
    private func loadLocations() {
        guard let url = Bundle.main.url(forResource: "LocationList", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([LocationItem].self, from: data)
        else { return }
        
        locations = decoded
    }
}
