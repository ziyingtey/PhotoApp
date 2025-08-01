//
//  SceneDelegate.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 30/07/2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        let window = UIWindow(windowScene: windowScene)
        
        // Create the PhotoCollectionViewController and wrap it in a navigation controller
//        let photoViewController = PhotoCollectionViewController()
//        let navigationController = UINavigationController(rootViewController: photoViewController)
        
        window.rootViewController = MainTabBarController()
        self.window = window
        self.window?.makeKeyAndVisible()
    }
    
    
}

