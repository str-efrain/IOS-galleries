//
//  GalleryDetailView.swift
//  ios-gallery
//
//  Created by Efrain Mouton on 11/12/2025.
//

import SwiftUI

struct GalleryDetailView: View {
    var selectedGallery: Gallery?
    var body: some View {
        NavigationStack {
            
            if selectedGallery == nil {
                Text("Please select a gallery")
            } else {
                VStack {
                    Text("\(selectedGallery!.name)").font(.title).foregroundStyle(.tint)
                    Divider()
                    Text("\(selectedGallery!.location)").bold()
                    Text("\(selectedGallery!.description)")
                    Divider()
                    Text("List of artists").foregroundStyle(.tint).bold()
                    ForEach(selectedGallery!.artists, id: \.self) { artist in
                        NavigationLink {
                            ArtistDetailView(artist: artist)
                        } label: {
                            VStack {
                                Text("\(artist.name)").bold().foregroundStyle(.tint)
                                Text("\(artist.nationality)")
                            }
                        }
                        
                    }
                    Spacer()
                }
            }
        }
    }
}
