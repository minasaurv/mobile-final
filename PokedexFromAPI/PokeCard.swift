//
//  PokeCard.swift
//  PokedexFromAPI
//
//  Created by VANDERPOOL, WILHELMINA on 4/27/26.
//

import SwiftUI

struct PokeCard: View {
    @Environment(\.dismiss) var dismiss
    let pokemon: PokemonModel
    let species: PokemonSpeciesModel
    
    var body: some View {
        
        let flavor = species.flavor_text_entries.first {
            $0.language.name == "en"
        }?.flavor_text ?? "No flavor text to display."
        
        VStack{
            Text("Pokédex")
                .font(.largeTitle)
            AsyncImage(url: URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(pokemon.idFromURL).png")) { image in
                image
                    .resizable()
                    .interpolation(.none)
                    .scaledToFit()
                    .padding()
                    .frame(width: 200, height: 200)
            } placeholder: {
                ProgressView()
                    .frame(width: 200, height: 200)
            }
            Text(pokemon.name.capitalized)
                .padding(.bottom, 25)
            Text(flavor)
            Button(action: {dismiss()})
            {
                Text("Return")
                    .font(.largeTitle)
                    .foregroundStyle(Color.white)
                    .padding()
                    .background(.brown)
                    .cornerRadius(20)
            }
        }
    }
    
}
