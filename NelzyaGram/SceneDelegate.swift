//
//  SceneDelegate.swift
//  NelzyaGram
//
//  Created by Artiom on 02.08.25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        
        guard let scene = (scene as? UIWindowScene) else { return }
        self.window = UIWindow(windowScene: scene)
        AuthManager.shared.checkAuth { [weak self] exists in
            guard let self = self else { return }
            let window = exists ? Assembly.createTabBarView() : Assembly.createAuthView()
            self.window?.rootViewController = window
        }
        
        self.window?.makeKeyAndVisible()
        
        NotificationCenter.default.addObserver(self, selector: #selector(windowManager(nt: )), name: .vc, object: nil)
        
        
    }
    
    @objc func windowManager(nt: Notification) {
        guard let userInfo = nt.userInfo else { return }
        if let win = userInfo[String.vc] as? WindowCase {
            switch win {
            case .Registration:
                window?.rootViewController = Assembly.createRegView()
            case .Authorization:
                window?.rootViewController = Assembly.createAuthView()
            case .Main:
                window?.rootViewController = Assembly.createTabBarView()
            }
        }
                
    }

    
}


enum WindowCase {
    case Registration, Authorization, Main
}

extension Notification.Name {
    static let vc = Notification.Name("VC")
}

extension String {
    static let vc = "VC"
}
