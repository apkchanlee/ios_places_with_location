//
//  MapView.swift
//  Maps
//
//  Created by reos-admin on 28/07/25.
//

import SwiftUI
import MapKit

struct MapView: View {
    var landmark: Landmark
    
    var body: some View {
        Map(initialPosition: .region(region))
    }
    
    private var region: MKCoordinateRegion {
        
        MKCoordinateRegion(
            center: landmark.locationCoordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
        )
    }

}


