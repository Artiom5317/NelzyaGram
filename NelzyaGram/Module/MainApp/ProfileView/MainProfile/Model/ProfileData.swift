//
//  ProfileData.swift
//  NelzyaGram
//
//  Created by Artiom on 09.08.25.
//

import Foundation



struct ProfileData {
    let name: String
    let email: String
    let userName: String
    let bio: String
    let profilePictureURL: String
    
    init(data: [String: Any]) {
        self.name = data["name"] as? String ?? ""
        self.email = data["email"] as? String ?? ""
        self.userName = data["userName"] as? String ?? ""
        self.bio = data["bio"] as? String ?? ""
        self.profilePictureURL = data["photoURL"] as? String ?? ""
    }
}
