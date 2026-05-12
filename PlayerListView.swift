//
//  PlayerListView.swift
//  Zubear_NBA
//
//  Created by Zubear Nassimi on 2023-12-09.
//

import SwiftUI

struct PlayerListView: View {
    @State private var players: [Player] = []
    private let nbaService = NBAService()

    var body: some View {
        NavigationView {
            List(players) { player in
                NavigationLink(destination: PlayerMapView(player: player)) {
                    VStack(alignment: .leading) {
                        Text("\(player.first_name) \(player.last_name)")
                        Text(player.team.full_name).font(.subheadline).foregroundColor(.gray)
                    }
                }
            }
            .navigationTitle("NBA Players")
            .onAppear {
                nbaService.fetchPlayers { fetchedPlayers in
                    self.players = fetchedPlayers
                }
            }
        }
    }
}


#Preview {
    PlayerListView()
}
