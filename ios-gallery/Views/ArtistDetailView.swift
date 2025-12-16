//
//  ArtistDetailView.swift
//  ios-gallery
//
//  Created by Efrain Mouton on 11/12/2025.
//

import SwiftUI

struct ArtistDetailView: View {
    var artist: Artist
    var body: some View {
        VStack {
            Text("\(artist.name)").font(.title).foregroundStyle(.tint)
            Divider().foregroundStyle(.tint)
            Text("\(artist.nationality)")
            Text("\(artist.style)").bold()
            Text("\(artist.description)")
            Divider()
            Text("List of art").foregroundStyle(.tint)
            ForEach(artist.artworks, id: \.self) { art in
                NavigationLink {
                    ArtDetailView(art: art, artist: artist)
                } label: {
                    VStack {
                        Text("\(art.title)").bold().foregroundStyle(.tint)
                        Text("\(art.description)").lineLimit(1)
                    }
                }
            }
            Spacer()
        }
    }
}
