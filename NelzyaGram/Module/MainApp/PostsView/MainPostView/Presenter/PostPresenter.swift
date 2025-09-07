//
//  PostPresenter.swift
//  NelzyaGram
//
//  Created by Artiom on 05.08.25.
//

import Foundation


protocol PostPresenterProtocol: AnyObject {
    func signOut()
    func getPostData()
    var posts: [Post] { get set }
}

class PostPresenter: PostPresenterProtocol {
    
    weak var view: PostViewProtocol?
    let postManager = PostManager()
    var posts: [Post] = []
    
    init(view: PostViewProtocol) {
        self.view = view
    }
    
    
    func getPostData() {
        postManager.getAllPostData { [weak self] posts in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.posts = posts
                self.view?.postTablView.reloadData()
                print(posts)
                print(posts.count)
            }
        }
    }
    
    func signOut() {
        AuthManager.shared.logOut {[weak self] result in
            guard let self = self else { return }
            if result {
                self.view?.switchVC(goTo: .Authorization)
            } else {
                print("Не удалось выйти ХЗ")
            }
        }
    }
}
