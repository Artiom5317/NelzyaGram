//
//  CommentsManager.swift
//  NelzyaGram
//
//  Created by Artiom on 17.08.25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class CommentsManager {
    
    func setComment(in postID: String, commentText: String, completion: @escaping (Comment) -> Void) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let commentID = UUID().uuidString
        
        Firestore.firestore()
            .collection("posts")
            .document(postID)
            .collection("comments")
            .document(commentID)
            .setData([
                "commentID": commentID,
                "uid": uid,
                "text": commentText
            ])
        let commentData: [String: Any] = [
            "text": commentText,
            "commentID": commentID
        ]
        var comment = Comment(data: commentData)
        let smallUserInfo = SmallUserInfo(data: [
            "userName": "Artem123"
        ])
        comment.nameAndPhoto = smallUserInfo
        completion(comment)
    }
    
    
    func getComments(fromPostID iD: String, completion: @escaping ([Comment]) -> Void) {
        Firestore.firestore()
            .collection("posts")
            .document(iD)
            .collection("comments")
            .getDocuments { snap, error in
                guard error == nil else {return}
                guard let data = snap?.documents else { return }
                
                var comments: [Comment] = []
                let group = DispatchGroup()
                
                for commentData in data {
                    let userID = commentData.data()["uid"] as! String
                    
                    group.enter()
                    GetDataManager.shared.getSpecificUserData(uid: userID) { nameAndPhoto in
                        var comment = Comment(data: commentData.data())
                        comment.nameAndPhoto = nameAndPhoto
                        comments.append(comment)
                        group.leave()
                    }
                }
                group.notify(queue: .main) {
                    completion(comments)
                }
            }
    }
    
    
}
