//
//  FavoriteRepositoryTest.swift
//  DemoTest
//
//  Created by Jorge Mayta on 5/12/26.
//

import Testing
@testable import DemoTest

class MockRepository: FavoriteRepository {
    private(set) var favorites: Set<String> = ["Study SwiftUI", "Practice Jetpack Compose"]
    
    func getFavorites() -> Set<String> {
        return favorites
    }
    
    func addFavorite(favorite: String) {
        favorites.insert(favorite)
    }
    
    func removeFavorite(favorite: String) {
        favorites.remove(favorite)
    }
}

struct FavoriteRepositoryTest {
    
    @Test func getFavorites() {
        let repository = MockRepository()
        
        let favorites = repository.getFavorites()
        
        #expect(favorites.count == 2)
        
    }
    
    @Test func addFavorite() {
        let repository = MockRepository()
        let favorite = "Study SwiftUI"
        
        repository.addFavorite(favorite: favorite)
        let favorites = repository.getFavorites()
        
        #expect(favorites.count == 2)
    }
}
