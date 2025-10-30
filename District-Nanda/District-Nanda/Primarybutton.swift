//
//  Primarybutton.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI


struct PrimaryButton: View {
    let title: String
    var body: some View {
        Button(action: {}) {
            Text(title)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.purple)
                .cornerRadius(12)
        }
        .padding(.top)
    }
}
