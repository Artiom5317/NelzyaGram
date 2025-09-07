//
//  CreatePostPresenter.swift
//  NelzyaGram
//
//  Created by Artiom on 09.08.25.
//

import Foundation


protocol CreatePostPresenterProtocol: AnyObject {
    func createNewPost(postText: String, imageData: Data?)
    var postImageData: Data? { get set }
}

class CreatePostPresenter: CreatePostPresenterProtocol {
    weak var view: CreatePostViewProtocol?
    let profileManager = ProfileManager()
    var postImageData: Data?
    
    init(view: CreatePostViewProtocol) {
        self.view = view
    }
    
    func createNewPost(postText: String, imageData: Data?) {
        profileManager.createPost(postText: postText, image: imageData) { [weak self] in
            guard let self = self else { return }
            self.view?.closeSheet()
        }
    }
    
}
