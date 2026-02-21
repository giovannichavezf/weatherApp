//
//  WeatherResponse.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//


import Foundation

struct WeatherResponse: Codable {
    let location: LocationData
    let current: CurrentData
}

struct LocationData: Codable {
    let name: String
    let region: String
    let country: String
    let lat: Double
    let lon: Double
    let localtime: String
}

struct CurrentData: Codable {
    let last_updated: String
    let temp_c: Double
    let temp_f: Double
    let is_day: Int
    let uv: Double
    let condition: ConditionData
}

struct ConditionData: Codable {
    let text: String
    let icon: String
}