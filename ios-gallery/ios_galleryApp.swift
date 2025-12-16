//
//  ios_galleryApp.swift
//  ios-gallery
//
//  Created by Efrain Mouton on 09/12/2025.
//

import SwiftUI

@main
struct ios_galleryApp: App {
    @State var galleryDS = GalleryDataStore()
    var body: some Scene {
        WindowGroup {
            ContentView().environment(galleryDS)
        }
    }
}
