//
//  Assemly.swift
//  NelzyaGram
//
//  Created by Artiom on 02.08.25.
//

import UIKit



class Assembly {
    
    static func createRegView() -> UIViewController {
        let view = RegistrationViewController()
        let presetner = RegistrationPresenter(view: view)
        view.presetner = presetner
        return view
    }
    
    static func createAuthView() -> UIViewController {
        let view = AuthorizationViewController()
        let presenter = AuthorizationPresenter(view: view)
        view.presenter = presenter
        return view
    }
    
    //MainApp
    static func createTabBarView() -> UIViewController {
        let view = TabBarViewController()
        let presenter = TabBarPresenter(view: view)
        view.presenter = presenter
        return view
    }
    
    //1
    static func createPostView() -> UIViewController {
        let view = PostViewController()
        let presenter = PostPresenter(view: view)
        view.presenter = presenter
        return view
    }
    
    static func createProfileView() -> UIViewController {
        let view = ProfileViewController()
        let presenter = ProfilePresenter(view: view)
        view.presenter = presenter
        return view
    }
    
    static func createCreatePostView() -> UIViewController {
        let view = CreatePostViewController()
        let presenter = CreatePostPresenter(view: view)
        view.presenter = presenter
        return view
    }
    
    static func createCommentView(postID: String) -> UIViewController {
        let view = CommentViewController()
        let presenter = CommentPresenter(view: view, postID: postID)
        view.presenter = presenter
        return view
    }
    
}
