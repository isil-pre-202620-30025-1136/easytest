//
//  FavoriteRepository.swift
//  DemoTest
//
//  Created by Jorge Mayta on 5/12/26.
//

protocol FavoriteRepository {
    func getFavorites() -> Set<String>
    
    func addFavorite(favorite: String)
    
    func removeFavorite(favorite: String)
}
