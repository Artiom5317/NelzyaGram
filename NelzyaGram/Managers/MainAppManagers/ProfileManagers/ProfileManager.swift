//
//  ProfileManager.swift
//  NelzyaGram
//
//  Created by Artiom on 09.08.25.
//


import Foundation
import FirebaseAuth
import FirebaseFirestore
import FirebaseStorage


class ProfileManager {
    
    func getUserData(completion: @escaping (ProfileData) -> Void) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        Firestore.firestore()
            .collection("users")
            .document(uid)
            .getDocument { snap, error in
                guard error == nil else { return }
                
                if let data = snap?.data() {
                    let profileData = ProfileData(data: data)
                    UserDefaults.standard.set(profileData.userName, forKey: .userName)
                    completion(profileData)
                }
            }
    }
    
    func createPost(postText: String, image: Data?, completion: @escaping () -> Void) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let postID = UUID().uuidString
        Firestore.firestore()
            .collection("posts")
            .document(postID)
            .setData([
                "postID": postID,
                "userID": uid,
                "userName": UserDefaults.standard.string(forKey: .userName) ?? "unknownUser",
                "postText": postText,
                "likes": [String](),
                "likesCount": 0,
                
            ]) { [weak self] _ in
                guard let self = self else { return }
                guard let image else { return }
                
                let storage = Storage.storage()
                    .reference()
                    .child("notes")
                    .child(uid)
                    .child("\(UUID().uuidString).jpg")
                
                self.oneImageLoad(image, storage) { result in
                    switch result {
                    case .success(let url):
                        let photoURL = url.absoluteString
                        Firestore.firestore()
                            .collection("posts")
                            .document(postID)
                            .setData(["photoPostURL": photoURL], merge: true) { _ in
                                completion()
                            }
                        
                    case .failure(let failure):
                        print("Не понимаю ошибку \(failure)")
                    }
                }
            }
    }

    
    func oneImageLoad(_ image: Data?, _ storage: StorageReference, _ completion: @escaping (Result<URL, Error>) -> Void) {
        let metadata = StorageMetadata()
        metadata.contentType = "image/jpeg"
        
        guard let imageData = image else { return }
        
        DispatchQueue.main.async {
            storage.putData(imageData, metadata: metadata) { meta, error in
                guard let _ = meta else {
                    completion(.failure(error!))
                    return
                }
                storage.downloadURL { url, error in
                    guard let url = url else {
                        completion(.failure(error!))
                        return
                    }
                    completion(.success(url))
                }
            }
        }
    }
}



extension String {
    static let userName: String = "userName"
}
