//
//  WeatherDetailViewModel.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import SwiftUI
import Foundation
import MapKit

@MainActor
class WeatherDetailViewModel: ObservableObject {
    
    @Published var weather: WeatherResponse?
    @Published var isLoading = false
    @Published var showError = false
    @Published var errorMessage = ""
    
    @Published var selectedUnit = "C"
    
    var region = MKCoordinateRegion()
    
    var isDay: Bool {
        weather?.current.is_day == 1
    }
    
    var temperature: String {
        guard let weather else { return "--" }
        
        if selectedUnit == "C" {
            return "\(weather.current.temp_c) °C"
        } else {
            return "\(weather.current.temp_f) °F"
        }
    }
    
    func fetchWeather(for location: String) async {
        isLoading = true
        
        do {
            let response = try await WeatherService.shared.fetchWeather(for: location)
            self.weather = response
            configureMap(response)
        } catch {
            errorMessage = error.localizedDescription
            showError = true
        }
        
        isLoading = false
    }
    
    private func configureMap(_ response: WeatherResponse) {
            region = MKCoordinateRegion(
                center: CLLocationCoordinate2D(
                    latitude: response.location.lat,
                    longitude: response.location.lon
                ),
                span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
            )
        }
    
    func formatDate(_ string: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        
        if let date = formatter.date(from: string) {
            formatter.dateFormat = "dd/MM/yyyy HH:mm"
            return formatter.string(from: date)
        }
        
        return string
    }
    
    var formattedUV: String {
        guard let uv = weather?.current.uv else { return "--" }
        return String(format: "%.1f", uv)
    }
    
    var textColor: Color {
        isDay ? .black : .white
    }
}
