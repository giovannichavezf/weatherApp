//
//  FavoritesView.swift
//  WeatherApp
//
//  Created by Giovanni Chávez Flores on 21/02/26.
//

import SwiftUI

struct FavoritesView: View {
    
    @EnvironmentObject var viewModel: FavoritesViewModel
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns) {
                    ForEach(viewModel.favorites) { location in
                        NavigationLink {
                            WeatherDetailView(location: location)
                        } label: {
                            Image(location.nombre)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .padding()
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Favoritos")
        }
    }
}

