//
//  Profile-View.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 15/09/25.
//

import SwiftUI

struct Profile_View: View {
    @StateObject private var viewModel = SigninViewModel()
    
    var body: some View {
        
        let profile = viewModel.profile
        
        NavigationStack {
            
            ZStack {
                Color.black
                .edgesIgnoringSafeArea(.all)
                
                VStack {
                    
                    HStack {
                        
                        Button {
                            
                        } label: {
                            Image(systemName: "arrow.left")
                                .resizable()
                                .frame(width: 18, height: 18)
                                .foregroundColor(.white)
                        }
                        
                        
                        Text("Profile")
                            .font(.system(size: 20, weight: .bold, design: .default))
                            .foregroundColor(.white)
                    }
                    .padding()
                    
                    HStack {
                        
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .frame(width: 70, height: 70)
                            .foregroundStyle(.white)
                        
                        
                        
                            
                    }
                    
                    
                }
                
            }
        }
        
    }
}

#Preview {
    Profile_View()
}
