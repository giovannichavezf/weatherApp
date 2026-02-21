//
//  Helper.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import Foundation

struct Config {
    static var apiKey: String {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "WEATHER_API_KEY") as? String else {
            fatalError("API Key not found")
        }
        return key
    }
}
