//
//  ContentView.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI


struct HomeView: View {
    // Use the combined list of all events
    let allEvents = MockData.allEvents
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        
                        
                        TopBarView()
                        
                        
                        SearchBarView()
                        
                        
                        CategoryScrollView()
                        
                        
                        Carousel_view()
                        
                        
                        Text("Happening in Hyderabad")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                        
                        // List of all events
                        LazyVStack(spacing: 20) {
                            ForEach(allEvents, id: \.id) { item in
                                NavigationLink(destination: EventDetailView(item: item)) {
                                    EventRowView(item: item)
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
            }
        }
    }
}


#Preview {
    HomeView()
}
