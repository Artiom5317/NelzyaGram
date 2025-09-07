//
//  RegistrationPresenter.swift
//  NelzyaGram
//
//  Created by Artiom on 03.08.25.
//

import Foundation



protocol RegistrationPresenterProtocol: AnyObject {
    func registerNewUser(userData: UserLoginData)
}

class RegistrationPresenter: RegistrationPresenterProtocol {
    weak var view: RegistrationViewProtcol?
    let loginManager = LoginManager()
    
    init(view: RegistrationViewProtcol) {
        self.view = view
    }
    
    func registerNewUser(userData: UserLoginData) {
        loginManager.createNewUser(userData: userData) { isRegistered in
            if isRegistered {
                self.view?.switchVC(goTo: .Authorization)
            }
        }
    }
    
}


