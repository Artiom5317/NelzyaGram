//
//  CommentPresenter.swift
//  NelzyaGram
//
//  Created by Artiom on 17.08.25.
//

import Foundation


protocol CommentPresenterProtocol: AnyObject {
    var postID: String  {get}
    var comments: [Comment] { get set }
    func setupComement(commentText: String)
    func getCommentsData(postID: String)
}

class CommentPresenter: CommentPresenterProtocol {
    weak var view: CommentViewProtocol?
    let commentManager = CommentsManager()
    var postID: String
    var comments: [Comment] = []
    
    init(view: CommentViewProtocol, postID: String) {
        self.view = view
        self.postID = postID
    }
    
    func setupComement(commentText: String) {
        commentManager.setComment(in: postID, commentText: commentText) {[weak self] comment in
            guard let self = self else { return }
            comments.append(comment)
        }
    }
    
    func getCommentsData(postID: String) {
        commentManager.getComments(fromPostID: postID) { [weak self] commets in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.comments = commets
                self.view?.commentsTableView.reloadData()
            }
        }
    }
    
    
}
