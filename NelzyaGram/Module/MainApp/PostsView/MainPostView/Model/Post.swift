//
//  Post.swift
//  NelzyaGram
//
//  Created by Artiom on 11.08.25.
//

import Foundation


struct Post {
    let postID: String
//    let userName: String // УБИРАЕТ ТОЖЕ ЭТО ПОЛЕ
    var smallUserInfo: SmallUserInfo?
    let postText: String
    let userID: String // ЭТО ОСНОВА
    let likesCount: Int
    let likesArray: [String]
    let photoURL: String
    
    init(data: [String: Any]) {
//        self.userName = data["userName"] as? String ?? ""  УБИРАЕТ ЭТО ПОЛЕ
        self.postText = data["postText"] as? String ?? ""
        self.userID = data["userID"] as? String ?? ""
        self.likesArray = data["likes"] as? [String] ?? []
        self.likesCount = data["likesCount"] as? Int ?? 0
        self.photoURL = data["photoPostURL"] as? String ?? ""
        self.postID = data["postID"] as? String ?? ""
    }
    
}

struct SmallUserInfo {
    var userName: String
    var userPhotoURL : String?
    
    init(data: [String: Any]) {
        self.userName = data["userName"] as? String ?? ""
        self.userPhotoURL = data["photoURL"] as? String ?? ""
    }
}

