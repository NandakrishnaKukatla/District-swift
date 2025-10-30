//
//  Sigin-in-page.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 13/09/25.
//

import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct Sigin_in_page: View {
    @State var isSignIn: Bool = false
    @StateObject var viewmodel = SigninViewModel()
    var body: some View {
        NavigationStack{
            ZStack{
                
                
                LinearGradient(
                    gradient: Gradient(colors: [Color(red: 127/255, green: 0, blue: 1), .purple]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack{
                    
                    Text("District")
                        .font(.system(size: 55, weight: .semibold, design: .serif))
                        .foregroundColor(.white)
                    
                    Text("by Zomato")
                        .font(.system(size: 25, weight: .semibold, design: .serif))
                        .foregroundColor(.white)
                    
                    
                    GoogleSignInButton(action: {
                        
                        Task {
                            await viewmodel.signin()
                            isSignIn = true
                            
                        }
                        
                    })
                    .padding(.horizontal)
                    
                    
                    .navigationDestination(isPresented: $isSignIn){
                        HomeView()
                            .navigationBarBackButtonHidden()
                    }
                    
                    
                    
                    
                    
                    Text("Or")
                        .font(.system(size: 15, weight: .semibold, design: .default))
                        .foregroundColor(.white)
                    
                    
                    TextField("Mobile Number", text: .constant(""))
                        .padding(8)
                        .background()
                        .padding(.horizontal)
                    
                }
            }
        }
    }
}

#Preview {
    Sigin_in_page()
}
