//
//  Event-Detailed-view.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI


struct EventDetailView: View {
    let item: any DisplayableItem
    @Environment(\.dismiss) var dismiss
    @State var showShareSheet: Bool = false
    
    var body: some View {
        
        NavigationStack{
            ScrollView {
               
              HStack{
                  
                  
                  
                  Button{
                      dismiss()
                      showShareSheet = true
                  } label: {
                      Image(systemName: "xmark")
                          .foregroundColor(.white)
                          .padding(.leading , 300)

                  }
                  
                  .navigationDestination(isPresented: $showShareSheet){
                      HomeView()
                          .navigationBarBackButtonHidden()
                  }
                  
                }
                
                VStack {
                    
                    AsyncImage(url: URL(string: item.posterURL)) { phase in
                        if let image = phase.image {
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 300)
                                .clipped()
                        } else if phase.error != nil {
                            Color.red.frame(height: 300)
                        } else {
                            ProgressView().frame(height: 300)
                        }
                    }
                    
                    
//                    NetworkImage(urlString: item.posterURL)
//                        .frame(height: 300)
//                        .clipped()

                    VStack {
                        
                        Text(item.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text(item.itemType)
                            .font(.headline)
                            .foregroundColor(.purple)
                        
                        Divider().background(Color.gray)
                        

                        if let movie = item as? Movie {
                            MovieDetailSection(movie: movie)
                        } else if let show = item as? LiveShow {
                            ShowDetailSection(show: show)
                        } else if let dining = item as? Dining {
                            DiningDetailSection(dining: dining)
                        }

                        
                        
                    }
                    
                    
                }
                
                
            }
            .background(Color.black.ignoresSafeArea())
        }
        
        
        
        
        
        
        
        
        
//        NavigationStack{
//            ScrollView {
//                HStack {
//                    
//                    Spacer()
//                    Button {
//                        dismiss()
//                    } label: {
//                        Image(systemName: "xmark")
//                            .foregroundColor(.white)
//                            .padding(.trailing,20)
//                    }
//                }
//                
//                VStack(alignment: .leading) {
//                    NetworkImage(urlString: item.posterURL)
//                        .frame(height: 300)
//                        .clipped()
//                    
//                    VStack(alignment: .leading, spacing: 16) {
//                        Text(item.title)
//                            .font(.largeTitle)
//                            .fontWeight(.bold)
//                            .foregroundColor(.white)
//                        
//                        Text(item.itemType)
//                            .font(.headline)
//                            .foregroundColor(.purple)
//                        
//                        Divider().background(Color.gray)
//                        
//                        // Display details based on the type of item
//                        if let movie = item as? Movie {
//                            MovieDetailSection(movie: movie)
//                        } else if let show = item as? LiveShow {
//                            ShowDetailSection(show: show)
//                        } else if let dining = item as? Dining {
//                            DiningDetailSection(dining: dining)
//                        }
//                        
//                    }
//                    .padding()
//                }
//            }
//            .navigationDestination(isPresented: $showShareSheet){
//                HomeView()
//            }
//            .background(Color.black.ignoresSafeArea())
//            .navigationTitle("")
//            .navigationBarTitleDisplayMode(.inline)
//        }
    }
}


#Preview {
    EventDetailView(item: Movie(
        id: "1",
        title: "Test Movie",
        posterURL: "",
        language: "English",
        genre: ["Drama"],
        rating: 4.5,
        duration: "2h 10m",
        description: "A preview movie for testing.",
        cast: ["Actor A", "Actor B"],
        director: "Director X"
    ))
}

