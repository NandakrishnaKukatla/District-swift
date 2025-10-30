//
//  Carousel-view.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct Carousel_view: View {
    let movies = MockData.movies
    @State private var selectedMovie: Movie? = nil
    
    var body: some View {
        NavigationStack{
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    // Loop through the movies
                    ForEach(movies) { movie in
                        VStack(spacing: 12) {
                            NetworkImage(urlString: movie.posterURL)
                                .frame(width: 350, height: 200)
                                .cornerRadius(15)
                            
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(movie.title)
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundStyle(Color.white)
                                    
                                    Text("UA | \(movie.language) | \(movie.genre.first ?? "")")
                                        .font(.system(size: 14, weight: .light))
                                        .foregroundStyle(Color.gray)
                                }
                                
                                Spacer()
                                
                                Button {
                                    selectedMovie = movie
                                } label: {
                                    Text("Book Tickets")
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                        .frame(width: 140, height: 44)
                                        .foregroundColor(.white)
                                        .background(Color.purple)
                                        .cornerRadius(10)
                                }
                            }
                        }
                        .frame(width: 350)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationDestination(item: $selectedMovie) { movie in
            EventDetailView(item: movie)
                .navigationBarBackButtonHidden()
        }
    }
}
