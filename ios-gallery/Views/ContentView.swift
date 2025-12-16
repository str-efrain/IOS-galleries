//
//  ContentView.swift
//  ios-gallery
//
//  Created by Efrain Mouton on 09/12/2025.
//

import SwiftUI

struct ContentView: View {
    @Environment(GalleryDataStore.self) var galleryDS
    @State var selectedGallery: Gallery?
    var body: some View {
        TabView {
            Tab("Galleries", systemImage: "theatermask.and.paintbrush") {
                GalleriesListView(selectedGallery: $selectedGallery)
            }
            Tab("\(selectedGallery?.name ?? "No gallery")", systemImage: "theatermask.and.paintbrush") {
                GalleryDetailView(selectedGallery: selectedGallery)
            }
        }
        
    }
}
