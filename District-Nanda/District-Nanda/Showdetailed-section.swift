//
//  Showdetailed-section.swift
//  District-Nanda
//
//  Created by Nxt Wave mac mini 3 on 19/08/25.
//

import SwiftUI

struct ShowDetailSection: View {
    let show: LiveShow
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(show.date, systemImage: "calendar")
            Label(show.time, systemImage: "clock")
            Label(show.venue, systemImage: "location.fill")
            Text(show.description)
                .padding(.top, 8)
            
            PrimaryButton(title: "Book Tickets")
        }
        .foregroundColor(.gray)
    }
}
