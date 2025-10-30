//
//  Even-row View.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct EventRowView: View {
    let item: DisplayableItem
    
    var body: some View {
        HStack(spacing: 15) {
            NetworkImage(urlString: item.posterURL)
                .frame(width: 100, height: 120)
                .cornerRadius(10)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(item.itemType.uppercased())
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.purple)
                
                Text(item.title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .lineLimit(2)
                
                // Add specific details based on item type
                if let show = item as? LiveShow {
                    Text("\(show.venue) • \(show.date)")
                        .font(.caption)
                        .foregroundColor(.gray)
                } else if let movie = item as? Movie {
                    Text("\(movie.genre.joined(separator: ", "))")
                        .font(.caption)
                        .foregroundColor(.gray)
                } else if let dining = item as? Dining {
                    Text("\(dining.cuisine.joined(separator: ", ")) • \(dining.location)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            Spacer()
        }
    }
}


#Preview {
    EventRowView(item: LiveShow(
        id: "1",
        title: "Test Show",
        posterURL: "",
        genre: ["TestGenre"],
        date: "2025-08-22",
        time: "8:00 PM",
        venue: "Test Venue",
        description: "A test live show.",
        price: "₹999"
    ))
}
