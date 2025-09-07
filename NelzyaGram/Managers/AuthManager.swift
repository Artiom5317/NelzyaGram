//
//  AuthManager.swift
//  NelzyaGram
//
//  Created by Artiom on 04.08.25.
//

import Foundation
import FirebaseAuth

class AuthManager {
    private init() { }
    
    static let shared = AuthManager()
    
    //MARK: Мы проверяем если пользователь существует. Если да (true) то мы попадает на один экран, если false то на другой
    func checkAuth(completion: @escaping (Bool) -> Void) {
        if let user = Auth.auth().currentUser {
            user.reload { err in
                guard err == nil else {
                    completion(false)
                    return
                }
                completion(true)
            }
        } else {
            completion(false)
        }
    }
    
    
    func logOut(completion: @escaping (Bool) -> Void) {
        do {
            try Auth.auth().signOut()
            completion(true)
        } catch {
            print(error.localizedDescription)
            completion(false)
        }
    }
    
    
}
