//
//  MainTabView.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//


import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            LocationListView()
                .tabItem {
                    Label("Clima", systemImage: "cloud.sun")
                }
            
            FavoritesView()
                .tabItem {
                    Label("Favoritos", systemImage: "star")
                }
        }
    }
}