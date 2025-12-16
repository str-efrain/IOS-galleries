//
//  ArtDetailView.swift
//  ios-gallery
//
//  Created by Efrain Mouton on 11/12/2025.
//

import SwiftUI

struct ArtDetailView: View {
    var art: Artwork
    var artist: Artist
    var body: some View {
        VStack {
            Text("\(art.title)").foregroundStyle(.tint).font(.title)
            Divider().bold().foregroundStyle(.tint)
            Text("\(art.medium)")
            Text("\(art.dimensions)")
            Text("\(art.description)").foregroundStyle(.secondary)
            Divider()
            Text("Artist: \(artist.name)")
            Divider()
            Text("List of other art")
        }
    }
}

