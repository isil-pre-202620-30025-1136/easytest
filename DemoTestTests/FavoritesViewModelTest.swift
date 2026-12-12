//
//  FavoritesViewModelTest.swift
//  DemoTest
//
//  Created by Jorge Mayta on 5/12/26.
//

import Testing
@testable import DemoTest

class InMemoryFavoriteRepository: FavoriteRepository {
    private(set) var favorites: Set<String> = []
    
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

struct FavoritesViewModelTest {
    
    @Test func getFavoritesTest() {
        let repository: any FavoriteRepository = InMemoryFavoriteRepository()
        let viewModel = FavoritesViewModel(repository: repository)
        
        viewModel.getFavorites()

        #expect(viewModel.favorites.isEmpty)
        
    }
    
    @Test func toggleFavoriteTest() {
        let repository: any FavoriteRepository = InMemoryFavoriteRepository()
        let viewModel = FavoritesViewModel(repository: repository)
        
        let favorite = "Study SwiftUI"
        viewModel.toggleFavorite(favorite: favorite )
        #expect(viewModel.favorites.contains(favorite))
    }
}
