//
//  Categoryicon-view.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct CategoryIconView: View {
    let systemName: String
    let text: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: systemName)
                .font(.title2)
                .foregroundColor(.gray)
            
            Text(text)
                .font(.caption)
                .foregroundStyle(.gray)
        }
        .frame(width: 70)
    }
}
