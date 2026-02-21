//
//  Country.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import Foundation

struct Country: Identifiable, Codable {
    let id: Int
    let nombre: String
    let country: String
    let flag: String
}

struct LocationItem: Identifiable, Codable, Hashable {
    let id: Int
    let nombre: String
}
