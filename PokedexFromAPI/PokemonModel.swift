//
//  PokemonList.swift
//  PokedexFromAPI
//
//  Created by VANDERPOOL, WILHELMINA on 4/27/26.
//

import Foundation

struct PokemonListModel: Decodable {
    var results: [PokemonModel]
}

struct PokemonModel: Decodable, Identifiable {
    let name: String
    let url: String
    
    var id: String { name }
    
    var idFromURL: String {
        url.split(separator: "/").last.map(String.init) ?? "1"
    }
}

struct PokemonSpeciesModel: Decodable {
    var id: Int
    var flavor_text_entries: [PokemonSpeciesFlavorTextModel]
}

struct PokemonSpeciesFlavorTextModel: Decodable {
    var flavor_text: String
    var language: PokemonSpeciesFlavorTextLanguageModel
}

struct PokemonSpeciesFlavorTextLanguageModel: Decodable {
    var name: String
}

struct SelectedPokemon: Identifiable {
    let id = UUID()
    let pokemon: PokemonModel
    let species: PokemonSpeciesModel
}
