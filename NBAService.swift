//
//  NBAService.swift
//  Zubear_NBA
//
//  Created by Zubear Nassimi on 2023-12-09.
//

import Foundation

class NBAService {
    func fetchPlayers(completion: @escaping ([Player]) -> ()) {
        let url = URL(string: "https://www.balldontlie.io/api/v1/players")!

        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil else { return }

            do {
                let playerResponse = try JSONDecoder().decode(PlayerResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(playerResponse.data)
                }
            } catch {
                print(error)
            }
        }

        task.resume()
    }
}
