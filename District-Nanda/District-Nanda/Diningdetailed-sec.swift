//
//  Diningdetailed-sec.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct DiningDetailSection: View {
    let dining: Dining
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(dining.location, systemImage: "map.fill")
            Label("Rating: \(String(format: "%.1f", dining.rating)) ⭐", systemImage: "star.fill")
            Label("Price for two: \(dining.priceForTwo)", systemImage: "indianrupeesign.circle")
            Text(dining.description)
                .padding(.top, 8)
            
            PrimaryButton(title: "Get Directions")
        }
        .foregroundColor(.gray)
    }
}

#Preview {
    DiningDetailSection(dining: MockData.dining.first!)
}
