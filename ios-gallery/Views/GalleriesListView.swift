//
//  GalleriesListView.swift
//  ios-gallery
//
//  Created by Efrain Mouton on 11/12/2025.
//

import SwiftUI

struct GalleriesListView: View {
    @Environment(GalleryDataStore.self) var galleryDS
    @Binding var selectedGallery: Gallery?
    @State var loading = true
    var body: some View {
        
        VStack{
            if loading {
                ProgressView("Loading...")
            } else {
                List(galleryDS.getGalleries(), id: \.self, selection: $selectedGallery) { gallery in
                    VStack {
                        Text("\(gallery.name)").font(.title).foregroundStyle(.tint)
                        Text("\(gallery.location)").bold()
                        Text("\(gallery.description)").lineLimit(1)
                    }
                }
            }
        }.task {
            await galleryDS.loadData()
            loading = false
        }
    }
}
