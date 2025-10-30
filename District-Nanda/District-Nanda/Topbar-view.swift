//
//  Topbar-view.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct TopBarView: View {
    @State var isClicked: Bool = false
    var body: some View {
        HStack {
            
            
            Button {
                
            } label: {
                Image(systemName: "location.fill")
                    .foregroundStyle(.gray)
            }

            VStack(alignment: .leading) {
                Text("Current Location")
                    .font(.caption)
                    .foregroundStyle(.gray)
                Text("Hyderabad")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
            }
            
            Spacer()
            
            Image(systemName: "person.crop.circle")
                .font(.title)
                .foregroundStyle(.gray)
        }
        .padding(.horizontal, 20)
    }
}
