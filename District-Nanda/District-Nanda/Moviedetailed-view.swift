//
//  Moviedetailed-view.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct MovieDetailSection: View {
    let movie: Movie
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("About the Movie")
                .font(.title2).fontWeight(.semibold).foregroundColor(.white)
            Text(movie.description)
                .foregroundColor(.gray)
            Text("Cast: \(movie.cast.joined(separator: ", "))")
                .foregroundColor(.gray)
            Text("Director: \(movie.director)")
                .foregroundColor(.gray)
            
            PrimaryButton(title: "Book Tickets")
        }
    }
}

#Preview {
    MovieDetailSection(movie: .init(id: "1", title: "Test", posterURL: "", language: "", genre: [], rating: 0, duration: "", description: "", cast: [], director: ""))
}