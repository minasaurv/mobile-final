//
//  AboutView.swift
//  PokedexFromAPI
//
//  Created by VANDERPOOL, WILHELMINA on 4/29/26.
//

enum favorites: String, CaseIterable {
    case color = "color"
    case sport = "sport"
    case pokemon = "pokemon"
    
    var displayText: String {
        switch self {
        case .color:
            return "Green"
        case .sport:
            return "Skateboarding"
        case .pokemon:
            return "Venusaur"
        }
    }
    
}




import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image("headshot_new")
                    .cornerRadius(100)
            Text("Created by MinasaurV")
                .font(.subheadline)
            Divider()
            Text("Hello there! I'm Mina, a Computer Information Science student at Ozarks Technical Community College (Ozarks Tech). I work in Ozarks Tech's Web Services department and lead the campus tech club, Tech2Gether. I love building useful things and learning new technologies.")
            
            ForEach(favorites.allCases, id: \.self) { favorite in
                Text("Favorite \(favorite.rawValue): \(favorite.displayText)")
            }
            Link("View app on GitHub", destination: URL(string: "https://github.com/minasaurv/mobile-final")!)
                .padding(.bottom, 5)
            Link("Visit my Website", destination: URL(string: "https://minasaur.com")!)
                .padding(.bottom, 5)
        }
        .padding()
    }
}
#Preview {
    AboutView()
}
