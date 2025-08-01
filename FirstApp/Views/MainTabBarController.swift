//
//  MainTabBarController.swift
//  FirstApp
//
//  Created by Zi Ying Tey on 31/07/2025.
//


import UIKit

class MainTabBarController: UITabBarController{
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        let homeVC = UIViewController()
        homeVC.view.backgroundColor = .systemBackground
        homeVC.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house.fill"), tag: 0)
        
        let searchVC = UIViewController()
        searchVC.view.backgroundColor = .systemBackground
        searchVC.tabBarItem = UITabBarItem(title: "Search", image: UIImage(systemName: "magnifyingglass"), tag: 1)
        
        let addVC = UINavigationController(rootViewController: PhotoCollectionViewController())
        addVC.tabBarItem = UITabBarItem(title: "Add", image: UIImage(systemName: "plus.app.fill"), tag: 2)
        
        let notificationsVC = UIViewController()
        notificationsVC.view.backgroundColor = .systemBackground
        notificationsVC.tabBarItem = UITabBarItem(title: "Notifications", image: UIImage(systemName: "bell.fill"), tag: 3)
        
        let profileVC = UIViewController()
        profileVC.view.backgroundColor = .systemBackground
        profileVC.tabBarItem = UITabBarItem(title: "Profile", image: UIImage(systemName: "person.fill"), tag: 4)
        
        viewControllers = [homeVC, searchVC, addVC, notificationsVC, profileVC]
        
//        tabBar.barTintColor = UIColor.black //background color
//        tabBar.tintColor = UIColor.blue //selected icon color
//        tabBar.unselectedItemTintColor = UIColor.lightGray //unselected icon color
        
        
        if #available(iOS 15.0, *) {
                   let appearance = UITabBarAppearance()
                   appearance.configureWithOpaqueBackground()
                   appearance.backgroundColor = .white
                   appearance.stackedLayoutAppearance.selected.iconColor = .blue
                   appearance.stackedLayoutAppearance.normal.iconColor = .lightGray
           
                   
                   tabBar.standardAppearance = appearance
                   tabBar.scrollEdgeAppearance = appearance
               } else {
                   // For iOS 13/14
                   tabBar.barTintColor = .white
                   tabBar.tintColor = .blue
                   tabBar.unselectedItemTintColor = .lightGray
                   
               }

               // Apply consistent color settings for all iOS versions
//        tabBar.layer.borderWidth = 3
               tabBar.tintColor = .blue
               tabBar.unselectedItemTintColor = .lightGray
        
    }
}
