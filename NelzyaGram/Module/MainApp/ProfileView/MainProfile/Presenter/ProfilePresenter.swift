//
//  ProfilePresenter.swift
//  NelzyaGram
//
//  Created by Artiom on 08.08.25.
//

import Foundation


protocol ProfilePresenterProtocol: AnyObject {
    func getData()
    func signOut()
}

class ProfilePresenter: ProfilePresenterProtocol {
    
    weak var view: ProfileViewProtocol?
    let profileManager = ProfileManager()
    
    init(view: ProfileViewProtocol) {
        self.view = view
    }
    
    func getData() {
        profileManager.getUserData { [weak self] profileData in
            guard let self = self else { return }
            self.view?.nameLabel.text = profileData.name
            print(profileData)
        }
    }
    
    func signOut() {
        AuthManager.shared.logOut {[weak self] result in
            guard let self = self else { return }
            if result {
                self.view?.switchVC(goTo: .Authorization)
            } else {
                print("Не удалось выйти ХЗ")
            }
        }
    }
}
