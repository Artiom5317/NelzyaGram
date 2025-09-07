//
//  Comment.swift
//  NelzyaGram
//
//  Created by Artiom on 18.08.25.
//

import Foundation


struct Comment {
    var nameAndPhoto: SmallUserInfo?
    let commentText: String
    let commentID: String
    
    init(data: [String: Any]) {
        self.commentText = data["text"] as? String ?? ""
        self.commentID = data["commentID"] as? String ?? ""
    }
}

