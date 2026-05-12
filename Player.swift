//
//  Player.swift
//  Zubear_NBA
//
//  Created by Zubear Nassimi on 2023-12-09.
//

import Foundation

struct PlayerResponse: Codable {
    let data: [Player]
}

struct Player: Codable, Identifiable {
    let id: Int
    let first_name: String
    let last_name: String
    let team: Team
}

struct Team: Codable {
    let city: String
    let full_name: String
}

