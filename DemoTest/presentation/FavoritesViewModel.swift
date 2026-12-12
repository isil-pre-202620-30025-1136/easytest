//
//  FavoritesViewModel.swift
//  DemoTest
//
//  Created by Jorge Mayta on 5/12/26.
//

import Observation

@Observable
class FavoritesViewModel {
    
    private(set) var favorites: Set<String> = []
    
    private let repository: any FavoriteRepository
    
    init(repository: any FavoriteRepository) {
        self.repository = repository
    }
    
    func getFavorites() {
        favorites = repository.getFavorites()
    }
    
    func toggleFavorite(favorite: String) {
        if favorites.contains(favorite) {
            repository.removeFavorite(favorite: favorite)
        } else {
            repository.addFavorite(favorite: favorite)
        }
        
        favorites = repository.getFavorites()
    }
    
    
}
