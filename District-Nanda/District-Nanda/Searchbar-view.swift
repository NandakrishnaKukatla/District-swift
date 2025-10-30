//
//  Searchbar-view.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct SearchBarView: View {
    @State private var searchText = ""
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            TextField("Search for Movies, Events, Dining", text: $searchText)
                .foregroundColor(.white)
        }
        .padding(12)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(10)
        .padding(.horizontal, 20)
    }
}
