//
//  UnsplashAPIService.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 30/07/2025.
//

import Foundation
import Combine

protocol UnsplashAPIServiceProtocol {
    func fetchPhotos(page: Int, perPage: Int) -> AnyPublisher<[UnsplashPhoto], NetworkError>
    func searchPhotos(query: String, page: Int, perPage: Int) -> AnyPublisher<SearchPhotosResponse, NetworkError>
}

class UnsplashAPIService: UnsplashAPIServiceProtocol {
    private let networkManager: NetworkManagerProtocol
    
    init(networkManager: NetworkManagerProtocol = NetworkManager.shared) {
        self.networkManager = networkManager
    }
    
    func fetchPhotos(page: Int = 1, perPage: Int = Constants.UnsplashAPI.defaultPerPage) -> AnyPublisher<[UnsplashPhoto], NetworkError> {
        let parameters: [String: Any] = [
            "page": page,
            "per_page": perPage,
            "order_by": "latest"
        ]
        
        return networkManager.request(Constants.UnsplashAPI.photosEndpoint, parameters: parameters)
    }
    
    func searchPhotos(query: String, page: Int = 1, perPage: Int = Constants.UnsplashAPI.defaultPerPage) -> AnyPublisher<SearchPhotosResponse, NetworkError> {
        let parameters: [String: Any] = [
            "query": query,
            "page": page,
            "per_page": perPage,
            "orientation": "portrait"
        ]
        
        return networkManager.request(Constants.UnsplashAPI.searchPhotosEndpoint, parameters: parameters)
    }
} 