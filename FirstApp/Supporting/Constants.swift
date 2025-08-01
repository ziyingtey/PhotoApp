//
//  Constants.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 30/07/2025.
//

import Foundation

struct Constants {
    
    // MARK: - API Configuration
    struct UnsplashAPI {
        static let baseURL = "https://api.unsplash.com"
        static let accessKey = "8E21WZgnymuvxAXfGvms2wy-nuGJVnwj0vf2DyCt2Qo"
        
        // Endpoints
        static let photosEndpoint = "/photos"
        static let searchPhotosEndpoint = "/search/photos"
        
        // Parameters
        static let defaultPerPage = 30
        static let maxPerPage = 100
    }
    
    // MARK: - UI Configuration
    struct UI {
        static let collectionViewMinimumSpacing: CGFloat = 2
        static let collectionViewItemsPerRow = 2
    }
}
