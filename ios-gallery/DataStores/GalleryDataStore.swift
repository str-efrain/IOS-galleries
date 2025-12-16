//
//  GalleryDataStore.swift
//  ios-gallery
//
//  Created by Efrain Mouton on 09/12/2025.
//

import Foundation
@Observable
class GalleryDataStore{
    private var galleries = Galleries()
    
    init(){
        
    }
    
    func getGalleries() -> [Gallery] {
        return galleries.galleries
    }
    private func sort() {
        galleries.galleries.sort { g1, g2 in
            g1.id < g2.name
        }
    }
    
    func loadData() async {
        //simulate async call
        do {
            print("⏳ Simulating 2-second load delay...")
            try await Task.sleep(for: .seconds(2)) // Simulate long load
            // load movies
            galleries = try load("galleries.json")
            // sort
            sort()
            print("✅ Data loaded successfully.")
            
        } catch {
            print("❌ Failed to load uurrooster:", error)
            //movies is lege array
            
            galleries.galleries = []
        }
    }
}
