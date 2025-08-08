//
//  ContentView.swift
//  Maps
//
//  Created by reos-admin on 28/07/25.
//

import SwiftUI

struct ContentView: View {
    
    @Environment(ModelData.self) var modelData;
    @State private var showFavourites: Bool = false
    
    private var filteredLandmarks: [Landmark] {
        modelData.landmarks.filter{landmark in
            !showFavourites || landmark.isFavorite
        }
    }

    var body: some View {
        
        @Bindable var modelData = modelData
    
        NavigationSplitView {
            List {
                
                Toggle(isOn: $showFavourites) {
                    Text("Filter by favourite")
                }
                
                ForEach(filteredLandmarks) { landmark in
                    LandmarkRow(landmark: landmark)
                        .padding(.vertical, 8)
                }
                
                ForEach(filteredLandmarks) { landmark in
                    
                }
            }
        } detail: {
            Text("Select a landmark to see more details.")
        }
    }
}



#Preview {
    ContentView().environment(ModelData())
}
