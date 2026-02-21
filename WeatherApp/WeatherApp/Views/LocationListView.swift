//
//  LocationListView.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import SwiftUI

struct LocationListView: View {
    
    @StateObject private var viewModel = LocationListViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.locations) { location in
                NavigationLink {
                    WeatherDetailView(location: location)
                } label: {
                    HStack {
                        Text(location.nombre)
                        
                        Spacer()
                        
                        Image(location.nombre)
                            .resizable()
                            .frame(width: 50, height: 30)
                            
                    }
                }
            }
            .padding(.vertical, 8)
            .navigationTitle("Paises")
        }
    }
}
