//
//  LandmarkRow.swift
//  Maps
//
//  Created by reos-admin on 28/07/25.
//

import SwiftUI

struct LandmarkRow: View {

    var landmark: Landmark
    
    var body: some View {
        
        NavigationLink(destination: LandmarkDetail(landmark: landmark)) {
            HStack {
                landmark.image
                    .resizable()
                    .frame(width: 50, height: 50)
                    .cornerRadius(50 / 2)
                
                VStack(alignment: .leading) {
                    
                    HStack {
                        
                        Text(landmark.name)
                            .font(.headline)
                        
                        Image(systemName: landmark.isFavorite ? "star.fill" :"star")
                            .foregroundColor(landmark.isFavorite ? .yellow : .secondary)
                    }
                    
                    Text(landmark.park)
                        .font(.caption)
                        .lineLimit(1)
                    
                    Text(landmark.description)
                        .font(.caption)
                        .lineLimit(1)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

#Preview {
    var modelData = ModelData()
    LandmarkRow(landmark: modelData.landmarks[0])
}
