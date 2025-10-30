//
//  Mock-data.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import Foundation

// A protocol to represent any item that can be displayed
protocol DisplayableItem: Identifiable {
    var id: String { get }
    var title: String { get }
    var posterURL: String { get }
    var itemType: String { get }
}

struct Movie: DisplayableItem, Hashable {
    var id: String
    var title: String
    var posterURL: String
    let itemType = "Movie"
    
    let language: String
    let genre: [String]
    let rating: Double
    let duration: String
    let description: String
    let cast: [String]
    let director: String
}

struct LiveShow: DisplayableItem, Hashable {
    var id: String
    var title: String
    var posterURL: String
    let itemType = "Live Show"
    
    let genre: [String]
    let date: String
    let time: String
    let venue: String
    let description: String
    let price: String
}

struct ComedyShow: DisplayableItem, Hashable {
    var id: String
    var title: String
    var posterURL: String
    let itemType = "Comedy Show"

    let genre: [String]
    let date: String
    let time: String
    let venue: String
    let description: String
    let price: String
}

struct Dining: DisplayableItem, Hashable {
    var id: String
    var title: String
    var posterURL: String
    let itemType = "Dining"
    
    let cuisine: [String]
    let location: String
    let rating: Double
    let description: String
    let priceForTwo: String
}


// MARK: - Mock Data Source
struct MockData {
    
    static let movies: [Movie] = [
        Movie(id: "mov001", title: "Kalki 2898 AD", posterURL: "https://m.media-amazon.com/images/M/MV5BMTM3ZGUwYTEtZTI5NS00ZmMyLTk2YmQtMWU4YjlhZTI3NjRjXkEyXkFqcGc@._V1_.jpg", language: "Telugu", genre: ["Sci-Fi", "Action"], rating: 8.9, duration: "3h 5m", description: "A modern-day avatar of Vishnu, a Hindu god, who is believed to have descended to earth to protect the world from evil forces.", cast: ["Prabhas", "Amitabh Bachchan", "Deepika Padukone"], director: "Nag Ashwin"),
        Movie(id: "mov002", title: "Pushpa 2: The Rule", posterURL: "https://m.media-amazon.com/images/M/MV5BZjJmMjJmYWMtNTQyYy00NzcxLWE5N2EtMTY5NjRhMGZmYjNlXkEyXkFqcGc@._V1_.jpg", language: "Telugu", genre: ["Action", "Crime"], rating: 9.2, duration: "3h 20m", description: "The saga continues as Pushpa's rise in the world of red sandalwood smuggling faces new challenges and enemies.", cast: ["Allu Arjun", "Fahadh Faasil", "Rashmika Mandanna"], director: "Sukumar"),
        Movie(id: "mov003", title: "Singham Again", posterURL: "https://m.media-amazon.com/images/M/MV5BMjQzZDExZDEtYjAxYy00ZGVhLWE4YWItNTVkZjA5ZjVjZWM3XkEyXkFqcGc@._V1_.jpg", language: "Hindi", genre: ["Action", "Cop Universe"], rating: 8.8, duration: "2h 45m", description: "DCP Bajirao Singham returns to take on a new and formidable enemy threatening the nation.", cast: ["Ajay Devgn", "Akshay Kumar", "Ranveer Singh"], director: "Rohit Shetty")
    ]
    
    static let liveShows: [LiveShow] = [
        LiveShow(id: "ls001", title: "KARTHIK Live FUSION EDITION", posterURL: "https://placehold.co/500x750/1a1a1a/ffffff?text=Karthik+Live", genre: ["Music", "Fusion"], date: "22 Aug 2025", time: "8:00 PM", venue: "Odeum By Prism, Gachibowli", description: "A soulful blend of Indian classical, contemporary, and world music elements.", price: "₹1499 onwards"),
        LiveShow(id: "ls002", title: "Candlelight: Tribute to A.R. Rahman", posterURL: "https://placehold.co/500x750/1a1a1a/ffffff?text=Candlelight", genre: ["Music", "Tribute"], date: "24 Aug 2025", time: "9:00 PM", venue: "Radisson Blu Plaza, Banjara Hills", description: "Experience the magic of A.R. Rahman's iconic scores in an intimate setting.", price: "₹1399 onwards")
    ]
    
    static let comedyShows: [ComedyShow] = [
        ComedyShow(id: "cs001", title: "Thursday Night Standup", posterURL: "https://placehold.co/500x750/1a1a1a/ffffff?text=Standup", genre: ["Comedy", "Open Mic"], date: "21 Aug 2025", time: "8:30 PM", venue: "Cliff Cafe, Madhapur", description: "Hyderabad's funniest open mic night, where fresh talent and seasoned comics test their new material.", price: "₹100")
    ]
    
    static let dining: [Dining] = [
        Dining(id: "din001", title: "Jewel of Nizam", posterURL: "https://placehold.co/500x750/1a1a1a/ffffff?text=Jewel+of+Nizam", cuisine: ["Hyderabadi", "Mughlai"], location: "The Golkonda Hotel, Masab Tank", rating: 4.8, description: "Experience royal dining with authentic Hyderabadi cuisine in a luxurious setting.", priceForTwo: "₹4000"),
        Dining(id: "din002", title: "Olive Bistro & Bar", posterURL: "https://placehold.co/500x750/1a1a1a/ffffff?text=Olive+Bistro", cuisine: ["Italian", "Mediterranean"], location: "Jubilee Hills", rating: 4.6, description: "A rustic and charming bistro offering stunning views of Durgam Cheruvu.", priceForTwo: "₹2500")
    ]
    
    // A combined list for the main feed
    static var allEvents: [any DisplayableItem] {
        return movies + liveShows + comedyShows + dining
    }
}


