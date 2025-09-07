//
//  PostManager.swift
//  NelzyaGram
//
//  Created by Artiom on 10.08.25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore
import FirebaseStorage


//class PostManager {
//    
//    
//    func getAllPostData(completion: @escaping ([Post]) -> Void) {
//        guard let uid = Auth.auth().currentUser?.uid else { return }
//        Firestore.firestore()
//            .collection("posts")
//            .getDocuments { snap, err in
//                guard err == nil else { return }
//                
//                if let data = snap?.documents {
//                    var posts: [Post] = []
//                    data.forEach {
//                        let post = Post(data: $0.data())
//                        posts.append(post)
//                    }
//                    completion(posts)
//                }
//            }
//    }
//}

//class PostManager {
//
//    func getAllPostData(completion: @escaping ([Post]) -> Void) {
//        guard let _ = Auth.auth().currentUser?.uid else { return }
//        Firestore.firestore()
//            .collection("posts")
//            .getDocuments { snap, err in
//                guard err == nil else { return }
//                
//                if let data = snap?.documents {
//                    var posts: [Post] = []
//                    data.forEach { postData in
//                        let userID = postData.data()["userID"] as! String
//                        GetDataManager.shared.getSpecificUserData(uid: userID) { SmallUserInfo in
//                            var post = Post(data: postData.data())
//                            post.smallUserInfo = SmallUserInfo
//                            posts.append(post)
//                        }
//                    }
//                    print(posts)
//                    completion(posts)
//                }
//            }
//        
//    }
//}


class PostManager {
    
    func getAllPostData(completion: @escaping ([Post]) -> Void) {
        guard let _ = Auth.auth().currentUser?.uid else { return }
        
        Firestore.firestore()
            .collection("posts")
            .getDocuments { snap, err in
                guard err == nil else { return }
                guard let data = snap?.documents else { return }
                
                var posts: [Post] = []
                let group = DispatchGroup()
                
                for postData in data {
                    let userID = postData.data()["userID"] as! String
                    
                    group.enter()
                    GetDataManager.shared.getSpecificUserData(uid: userID) { SmallUserInfo in
                        var post = Post(data: postData.data())
                        post.smallUserInfo = SmallUserInfo
                        posts.append(post)
                        group.leave()
                    }
                }
                group.notify(queue: .main) {
                    completion(posts)
                }
            }
    }
}
