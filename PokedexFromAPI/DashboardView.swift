//
//  DashboardView.swift
//  PokedexFromAPI
//
//  Created by VANDERPOOL, WILHELMINA on 4/29/26.
//


import SwiftUI

struct DashboardView: View {
    @StateObject private var viewModel = PokemonViewModel()
    @State var selectedPokemon: SelectedPokemon?
    
    var body: some View {
        TabView {
            NavigationStack {
                
                ZStack {
                    Image(.parchment)
                        .resizable()
                        .background(.brown)
                        .ignoresSafeArea(edges: .all)
                    
                    VStack {
                        if let list = viewModel.pokemonList {
                            ScrollView {
                                LazyVGrid(columns: Array(repeating: GridItem(), count: 3)) {
                                    ForEach(list.results) { poke in

                                        ZStack(alignment: .bottom) {

                                            AsyncImage(url: URL(string: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(poke.idFromURL).png")) { image in
                                                image
                                                    .resizable()
                                                    .interpolation(.none)
                                                    .scaledToFit()
                                                    .padding(.bottom, 25)
                                            } placeholder: {
                                                ProgressView()
                                                    .frame(width: 40, height: 40)
                                            }

                                            Text(poke.name.capitalized)
                                                .font(.caption)
                                                .padding(2)
                                        }
                                        .padding(3)
                                        .frame(width: 100, height: 110)
                                        .background(.brown)
                                        .clipShape(RoundedRectangle(cornerRadius: 10))
                                        .onTapGesture {
                                            viewModel.fetchPokeSpeciesData(speciesName: poke.name) { species in
                                                if let species = species {
                                                    selectedPokemon = SelectedPokemon(pokemon: poke, species: species)
                                                }
                                            }
                                        }
                                    }
                                }
                            }.padding()
                        }
                        else {
                            ProgressView("Loading Pokémon...")
                        }
                    }
                }
                .fullScreenCover(item: $selectedPokemon) { selected in
                    PokeCard(pokemon: selected.pokemon, species: selected.species)
                }
                .navigationTitle("Pokédex")
            }.tabItem {
                Label("Home", systemImage: "house")
            }
            AboutAPIView()
                .tabItem {
                    Label("API Information", systemImage: "info.circle")
                }
            AboutView()
                .tabItem {
                    Label("About Developer", systemImage: "gear")
                }
        }
    }
}

#Preview {
    DashboardView()
}
