//
//  AuthorizationPresenter.swift
//  NelzyaGram
//
//  Created by Artiom on 04.08.25.
//

import Foundation

protocol AuthorizationPresenterProtocol: AnyObject {
    func signin(userData: UserLoginData)
}

class AuthorizationPresenter: AuthorizationPresenterProtocol {
    let loginManager = LoginManager()
    weak var view: AuthorizationViewProtocol?
    
    init(view: AuthorizationViewProtocol) {
        self.view = view
    }
    
    
    func signin(userData: UserLoginData) {
        loginManager.authUser(userData: userData) { result in
            if result {
//                NotificationCenter.default.post(name: .vc, object: nil, userInfo: [String.vc: WindowCase.Post])
                self.view?.switchVC(goTo: .Main)
            } else {
                print("Error ")
            }
        }
    }
    
    
}
