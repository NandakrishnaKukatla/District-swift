//
//  CategoryScroll-view.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI



struct CategoryScrollView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 20) {
                CategoryIconView(systemName: "wand.and.stars", text: "For You")
                CategoryIconView(systemName: "fork.knife", text: "Dining")
                CategoryIconView(systemName: "guitars", text: "Events")
                CategoryIconView(systemName: "popcorn", text: "Movies")
                CategoryIconView(systemName: "gamecontroller", text: "Activities")
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    HomeView()
}
