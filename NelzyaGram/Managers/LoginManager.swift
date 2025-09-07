//
//  LoginManager.swift
//  NelzyaGram
//
//  Created by Artiom on 04.08.25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore


class LoginManager {
    
    //Регистрация
    func createNewUser(userData: UserLoginData, completion: @escaping (Bool) -> ()) {
        
        Auth.auth().createUser(withEmail: userData.email, password: userData.password) { [weak self] result, error in
            guard let self = self else { return }
            guard error == nil else {
                print(error!.localizedDescription)
                completion(false)
                return
            }
            setupUserData(userData: userData, uid: result?.user.uid ?? "") {
                //send verify
                result?.user.sendEmailVerification()
                // log OUT
                AuthManager.shared.logOut { _ in }
                completion(true)
            }
        }
    }
    
    func setupUserData(userData: UserLoginData, uid: String, completion: @escaping () -> Void) {
        Firestore.firestore()
            .collection("users")
            .document(uid)
            .setData([
                "name": userData.name ?? "",
                "email": userData.email,
                "date": Date(),
                "userName": generateRandomUsername(),
                "photoURL": ""
            ]) { _ in
                completion()
            }
    }
    
    func generateRandomUsername(length: Int = 10) -> String {
        let characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        return String((0..<length).compactMap { _ in characters.randomElement() })
    }
    
    //Авторизация
    func authUser(userData: UserLoginData, completion: @escaping (Bool) -> ()) {
        Auth.auth().signIn(withEmail: userData.email, password: userData.password) { result, error in
            guard error == nil else {
                print(error!.localizedDescription)
                completion(false)
                return
            }
            
            guard let user = result?.user else { return }
            
            if user.isEmailVerified {
                completion(true)
            } else {
                AuthManager.shared.logOut { _ in }
            }

        }
    }
    
}
