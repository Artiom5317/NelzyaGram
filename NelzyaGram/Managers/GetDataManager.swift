//
//  GetDataManager.swift
//  NelzyaGram
//
//  Created by Artiom on 17.08.25.
//

import Foundation
import FirebaseFirestore



class GetDataManager {
    private init() {}
    
    static let shared = GetDataManager()
    func getSpecificUserData(uid: String ,completion: @escaping (SmallUserInfo) -> Void) {
        
        
        Firestore.firestore()
            .collection("users")
            .document(uid)
            .getDocument { snap, error in
                guard error == nil else { return }
                
                if let data = snap?.data() {
                    let profileData = SmallUserInfo(data: data)
                    completion(profileData)
                }
            }
    }
    
}
