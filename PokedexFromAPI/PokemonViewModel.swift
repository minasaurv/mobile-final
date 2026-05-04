//
//  PokemonViewModel.swift
//  PokedexFromAPI
//
//  Created by VANDERPOOL, WILHELMINA on 4/27/26.
//

import Combine
import SwiftUI

class PokemonViewModel: ObservableObject {
    @Published var pokemonList: PokemonListModel? = nil
    @Published var pokemonSpecies: PokemonSpeciesModel? = nil
    
    init() {
        fetchPokeData()
    }

    func fetchPokeData() {
        guard let url = URL(string: "https://pokeapi.co/api/v2/pokemon?limit=151") else {
            print("Invalid URL")
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Request failed: \(error.localizedDescription)")
                return
            }

            guard let data = data else {
                print("No data returned")
                return
            }

            do {
                let pokemonList: PokemonListModel = try JSONDecoder().decode(PokemonListModel.self, from: data)

                DispatchQueue.main.async {
                    self.pokemonList = pokemonList
                }
            } catch {
                print("Decoding failed: \(error)")
            }
        }.resume()
    }
    
    func fetchPokeSpeciesData(speciesName: String, completion: @escaping (PokemonSpeciesModel?) -> Void) {
        guard let url = URL(string: "https://pokeapi.co/api/v2/pokemon-species/" + speciesName) else {
            print("Invalid URL")
            completion(nil)
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("Request failed: \(error.localizedDescription)")
                completion(nil)
                return
            }

            guard let data = data else {
                completion(nil)
                return
            }

            do {
                let pokemonSpecies = try JSONDecoder().decode(PokemonSpeciesModel.self, from: data)
                DispatchQueue.main.async {
                    completion(pokemonSpecies)
                }
            } catch {
                print("Decoding failed: \(error)")
                completion(nil)
            }
        }.resume()
    }
}
