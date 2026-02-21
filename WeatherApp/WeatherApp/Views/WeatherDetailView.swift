//
//  WeatherDetailView.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import SwiftUI
import MapKit

struct WeatherDetailView: View {
    
    let location: LocationItem
    @StateObject private var viewModel = WeatherDetailViewModel()
    @StateObject private var favoritesVM = FavoritesViewModel()
    
    var body: some View {
        ZStack {
            (viewModel.isDay ? Color("dayColor") : Color("nightColor"))
                            .ignoresSafeArea()
            if viewModel.isLoading {
                ProgressView()
                    .scaleEffect(1.5)
            } else if let weather = viewModel.weather {
                
                ScrollView {
                    VStack(spacing: 20) {
                        
                        Picker("Unidad", selection: $viewModel.selectedUnit) {
                            Text("C").tag("C")
                            Text("F").tag("F")
                        }
                        .pickerStyle(.segmented)
                        .padding()
                        
                        HStack {
                            
                            AsyncImage(url: URL(string: "https:\(weather.current.condition.icon)")) { image in
                                image.resizable()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 80, height: 80)
                            
                            Text(viewModel.temperature)
                                .font(.system(size: 40, weight: .bold))
                                .foregroundStyle(viewModel.textColor)
                            
                            Text("UV: \(viewModel.formattedUV)")
                                .foregroundStyle(viewModel.textColor)
                            
                        }.padding()
                        
                        Text("Hora Local: \(viewModel.formatDate(weather.location.localtime))")
                            .foregroundStyle(viewModel.textColor)
                        
                        Map(coordinateRegion: $viewModel.region)
                            .frame(height: 200)
                        
                        VStack(alignment: .trailing) {
                            Text("Última Actualización: \(viewModel.formatDate(weather.current.last_updated))")
                                .foregroundStyle(viewModel.textColor)
                        }
                    }
                    .padding()
                }
            }
        }
        
        .navigationTitle(location.nombre)
        .toolbar {
            Button {
                favoritesVM.toggleFavorite(location)
            } label: {
                Image(systemName: favoritesVM.isFavorite(location) ? "star.fill" : "star")
            }
        }
        .toolbarColorScheme(viewModel.isDay ? .light : .dark, for: .navigationBar)
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(viewModel.errorMessage)
        }
        .task {
            await viewModel.fetchWeather(for: location.nombre)
        }
    }
}
