//
//  APIInfoView.swift
//  PokedexFromAPI
//
//  Created by VANDERPOOL, WILHELMINA on 4/29/26.
//

import SwiftUI

struct AboutAPIView: View {
    var body: some View {
        VStack(spacing: 16) {
            AsyncImage(url: URL(string: "https://raw.githubusercontent.com/PokeAPI/media/master/logo/pokeapi_256.png"))
            { image in image } placeholder: {
                ProgressView()
                    .frame(width: 40, height: 40)
            }
            
            Text("The RESTful Pokémon API")
                .font(.subheadline)
            Divider()
            Link("Visit Website", destination: URL(string: "https://pokeapi.co/")!)
                .padding(.bottom, 5)
        }
        .padding()
    }
}
#Preview {
    AboutAPIView()
}
