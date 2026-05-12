//
//  PlayerMapView.swift
//  Zubear_NBA
//
//  Created by Zubear Nassimi on 2023-12-09.
//

import SwiftUI
import MapKit

struct PlayerMapView: View {
    var player: Player
    @State private var region = MKCoordinateRegion()

    var body: some View {
        Map(coordinateRegion: $region)
            .onAppear {
                self.setMapRegion()
            }
    }

    private func setMapRegion() {
        let geocoder = CLGeocoder()
        geocoder.geocodeAddressString(player.team.city) { (placemarks, error) in
            if let placemark = placemarks?.first, let location = placemark.location {
                self.region = MKCoordinateRegion(center: location.coordinate, span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05))
            }
        }
    }
}


//#Preview {
//    PlayerMapView()
//}
