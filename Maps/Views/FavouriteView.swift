//
//  FavouriteView.swift
//  Maps
//
//  Created by reos-admin on 07/08/25.
//

import SwiftUI

struct FavouriteView : View {
    
    @Binding var isFavorite: Bool
    
    var body: some View {
        
        Button(action: {
            isFavorite.toggle()
        }) {
            
            Image(systemName: isFavorite ? "star.fill" :"star")
                .foregroundColor(isFavorite ? .yellow : .secondary)
        }
        
    }
}

#Preview {
    FavouriteView(isFavorite: .constant(false))
}
