//
//  ChangeUserDataManager.swift
//  NelzyaGram
//
//  Created by Artiom on 17.08.25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore




class ChangeUserDataManager {
    
    
    func changeUserData(newUserName: String) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        Firestore.firestore()
            .collection("users")
            .document(uid)
            .updateData(["userName": newUserName]) { _ in
                UserDefaults.standard.set(newUserName, forKey: .userName)
            }
    }
    
    func changeUserNameInPostsAndComments() {
        Firestore.firestore()
            .collection("posts")
            
    }
}
