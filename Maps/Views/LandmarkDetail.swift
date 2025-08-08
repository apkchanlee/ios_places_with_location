//
//  LandmarkDetail.swift
//  Maps
//
//  Created by reos-admin on 28/07/25.
//

import SwiftUI
import MapKit

struct LandmarkDetail: View {
    @Environment(ModelData.self) var modelData;
    var landmark: Landmark
    
    private var landmarkIndex: Int {
        modelData.landmarks.firstIndex(where: { $0.id == landmark.id }) ?? 0;
    }
    
    var body: some View {
            
        @Bindable var modelData = modelData
        
        ScrollView {
            
            MapView(landmark: landmark)
                .frame(height: 300)
            
            Image(.charleyrivers)
                .resizable()
                .frame(width: 260, height: 260)
                .cornerRadius(130)
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 130)
                        .stroke(style: StrokeStyle(lineWidth: 4))
                        .foregroundColor(.white)
                })
                .shadow(radius: 8)
                .offset(y: -130)
                .padding(.bottom, -130)
            
            VStack(alignment: .leading) {
                HStack {
                    Text(landmark.name)
                        .font(.title)
                    
                    FavouriteView(isFavorite: $modelData.landmarks[landmarkIndex].isFavorite)
                }
                
                
                HStack {
                    Text(landmark.park)
                    Spacer()
                    Text(landmark.state)
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
                
                
                Divider()
                
                
                Text("About \(landmark.name)")
                    .font(.title2)
                Text(landmark.description)
            }
            .padding()
            
            
            Spacer()
        }
    }
}



#Preview {
    let modelData = ModelData()
    LandmarkDetail(landmark: modelData.landmarks[0])
        .environment(modelData)
}
