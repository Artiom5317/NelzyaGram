//
//  TabBarViewProtocol.swift
//  NelzyaGram
//
//  Created by Artiom on 08.08.25.
//

import UIKit

protocol TabBarViewProtocol: AnyObject {
    
}

class TabBarViewController: UITabBarController, TabBarViewProtocol {

    var presenter: TabBarPresenterProtocol!
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        view.backgroundColor = .green
        setTabs()
    }
    
    func setTabs() {
        let homeVC = UINavigationController(rootViewController: Assembly.createPostView())
        homeVC.tabBarItem.title = "Главная"
        homeVC.tabBarItem.image = UIImage(systemName: "house")
        
        
        let profileVC = UINavigationController(rootViewController: Assembly.createProfileView())
        profileVC.tabBarItem.title = "Профиль"
        profileVC.tabBarItem.image = UIImage(systemName: "person")
        
        setViewControllers([homeVC, profileVC], animated: false)
    }
    
    
}
