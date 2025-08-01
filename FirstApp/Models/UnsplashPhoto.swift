//
//  UnsplashPhoto.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 30/07/2025.
//

import Foundation

// MARK: - Photo Response Models
struct UnsplashPhoto: Codable, Identifiable {
    let id: String
    let createdAt: String
    let updatedAt: String?
    let width: Int
    let height: Int
    let color: String?
    let blurHash: String?
    let description: String?
    let altDescription: String?
    let urls: PhotoURLs
    let user: PhotoUser
    let likes: Int
    
    enum CodingKeys: String, CodingKey {
        case id
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case width, height, color
        case blurHash = "blur_hash"
        case description
        case altDescription = "alt_description"
        case urls, user, likes
    }
}

struct PhotoURLs: Codable {
    let raw: String
    let full: String
    let regular: String
    let small: String
    let thumb: String
    let smallS3: String?
    
    enum CodingKeys: String, CodingKey {
        case raw, full, regular, small, thumb
        case smallS3 = "small_s3"
    }
}

struct PhotoUser: Codable {
    let id: String
    let username: String
    let name: String
    let firstName: String?
    let lastName: String?
    let portfolioURL: String?
    let bio: String?
    let location: String?
    let profileImage: ProfileImage
    let totalLikes: Int
    let totalPhotos: Int
    let totalCollections: Int
    
    enum CodingKeys: String, CodingKey {
        case id, username, name, bio, location
        case firstName = "first_name"
        case lastName = "last_name"
        case portfolioURL = "portfolio_url"
        case profileImage = "profile_image"
        case totalLikes = "total_likes"
        case totalPhotos = "total_photos"
        case totalCollections = "total_collections"
    }
}

struct ProfileImage: Codable {
    let small: String
    let medium: String
    let large: String
}

// MARK: - Search Response Model
struct SearchPhotosResponse: Codable {
    let total: Int
    let totalPages: Int
    let results: [UnsplashPhoto]
    
    enum CodingKeys: String, CodingKey {
        case total
        case totalPages = "total_pages"
        case results
    }
} 
